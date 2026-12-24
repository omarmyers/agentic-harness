#!/usr/bin/env bash
# Install agentic-harness plugins for this user or for one project.
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage: ./install.sh [options] [plugin...]

With no options, installs or updates every plugin for your user (all projects).

  --project <dir>   Install into one project instead. Writes to its
                    .claude/settings.json; commit that file so your other
                    machines pick it up. Installs dev-team unless you name others.
  --with-ci         With --project: also add the GitHub Actions PR review.
  --local           Install from this folder instead of GitHub, so your edits
                    apply without pushing. User installs only.
  -h, --help        Show this help.
USAGE
}

die() { echo "error: $*" >&2; exit 1; }

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
project="" with_ci=false local_source=false plugins=()

while [ $# -gt 0 ]; do
  case "$1" in
    --project) [ $# -ge 2 ] || die "--project needs a directory"; project="$2"; shift 2 ;;
    --with-ci) with_ci=true; shift ;;
    --local) local_source=true; shift ;;
    -h|--help) usage; exit 0 ;;
    -*) usage >&2; die "unknown option: $1" ;;
    *) plugins+=("$1"); shift ;;
  esac
done

command -v claude >/dev/null || die "Claude Code is not installed: https://code.claude.com/docs"
if $with_ci && [ -z "$project" ]; then die "--with-ci needs --project <dir>"; fi
if $local_source && [ -n "$project" ]; then
  die "--local can't be used with --project: a path on this machine would break the project on others"
fi

# owner/repo, from an SSH or HTTPS GitHub remote. An SSH host alias
# (git@github-personal:...) works too.
origin="$(git -C "$here" remote get-url origin 2>/dev/null || true)"
repo="$(printf '%s\n' "$origin" | sed -nE 's#^(git@github[^:/]*:|ssh://git@github\.com/|https://([^@/]+@)?github\.com/)([^/]+/[^/]+)$#\3#p')"
repo="${repo%.git}"

if $local_source; then
  source="$here"
else
  [ -n "$repo" ] || die "this clone has no GitHub 'origin' remote yet. Push it to GitHub first, or use --local"
  source="$repo"
fi

if [ ${#plugins[@]} -eq 0 ]; then
  if [ -n "$project" ]; then
    plugins=(dev-team)
  else
    for dir in "$here"/plugins/*/; do plugins+=("$(basename "$dir")"); done
  fi
fi
for plugin in "${plugins[@]}"; do
  [ -d "$here/plugins/$plugin" ] || die "no such plugin: $plugin"
done

scope=user
if [ -n "$project" ]; then
  scope=project
  cd "$project"
  git rev-parse --is-inside-work-tree >/dev/null 2>&1 || die "$project is not a git repository"
  cd "$(git rev-parse --show-toplevel)"
fi

claude plugin marketplace add "$source" --scope "$scope"
claude plugin marketplace update agentic-harness
for plugin in "${plugins[@]}"; do
  claude plugin install "$plugin@agentic-harness" --scope "$scope"
  claude plugin update "$plugin@agentic-harness" --scope "$scope"
done

if $with_ci; then
  workflow=.github/workflows/claude-review.yml
  if [ -e "$workflow" ]; then
    echo "Kept the existing $workflow"
  else
    mkdir -p .github/workflows
    sed "s#__HARNESS_REPO__#$repo#" "$here/templates/claude-review.yml" > "$workflow"
    echo "Added $workflow. Its header lists the one-time GitHub setup."
  fi
fi

if [ "$scope" = project ]; then
  echo "Done. Commit .claude/settings.json$($with_ci && echo ' and the workflow') in $PWD."
else
  echo "Done. Restart Claude Code to load the plugins."
fi
