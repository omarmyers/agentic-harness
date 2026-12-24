# agentic-harness

My Claude Code agents and skills, kept in one repo and installable on any machine, for every project or just one.

The repo is a Claude Code [plugin marketplace](https://code.claude.com/docs/en/plugin-marketplaces): a catalog of plugins, where each plugin is a folder of agents and skills.

| Plugin | What it contains |
| --- | --- |
| `dev-team` | `pm`, `implementer` and `reviewer` agents; `plan-feature`, `backlog`, `next-task`, `debug`, `review-pr` and `ci-cd` skills |
| `mentor` | `mentor` agent; `debrief` and `check-in` skills |
| `toolbox` | `save-skill`, plus any general skills added later |

## Install

On a new machine, with Claude Code and git installed:

```bash
git clone https://github.com/omarmyers/agentic-harness.git ~/projects/agentic-harness
cd ~/projects/agentic-harness
./install.sh
```

| Goal | Command |
| --- | --- |
| Install or update everything, for all projects | `git pull && ./install.sh` |
| Install only some plugins | `./install.sh mentor toolbox` |
| Install `dev-team` into one project | `./install.sh --project ../my-app` |
| The same, plus AI review on its pull requests | `./install.sh --project ../my-app --with-ci` |
| Try local edits without pushing | `./install.sh --local` |

A project install writes to that project's `.claude/settings.json`. Commit the file, and Claude Code picks up the plugin wherever the project is cloned.

## Workflow

1. **Plan.** `claude --agent dev-team:pm`. Talk the idea through. The result is a spec in `docs/specs/`, then one GitHub issue per task once you approve the list.
2. **Build and review.** In a normal session, run `/dev-team:next-task`. It picks the most important unblocked issue, checks with you, runs the implementer and then the reviewer, and stops at a pull request.
3. **Merge.** You do this. No agent approves or merges. Merging closes the issue and unblocks the next one.
4. **Learn.** `claude --agent mentor:mentor`, then `Debrief me on PR 12`.

The spec holds the reasoning. The issues hold status and priority, using the labels `task` and `priority:high`, `priority:medium` or `priority:low`, and a `Blocked by: #12` line. Versions are milestones such as `v0.1`, and `next-task` finishes the current one before it starts the next. To rethink priorities, ask the PM to review the backlog.

The agents also work on their own, which suits small changes:

- `Use the dev-team:implementer agent to <change>`
- `Use the dev-team:reviewer agent on this branch`
- `Use the dev-team:implementer agent to fix the failing checks on PR 12`
- `/dev-team:debug <what is going wrong>`, or add `--coach` to be guided to the cause yourself

`/mentor:check-in` covers progress, quizzes, interview practice, and comparing yourself with a job posting.

## Pull request reviews

`--with-ci` adds `.github/workflows/claude-review.yml` to a project. GitHub Actions then runs the `review-pr` skill on each pull request. Once per GitHub repository:

1. Install the [Claude GitHub App](https://github.com/apps/claude) on it.
2. Run `claude setup-token`, then save the token as a repository secret: `gh secret set CLAUDE_CODE_OAUTH_TOKEN`. To pay by API usage instead, use an `ANTHROPIC_API_KEY` secret and swap the input in the workflow.
3. Commit the workflow and merge it to the default branch.

Each review uses your Claude subscription or API credit, and a new push to the pull request starts another.

The AI review reads code but doesn't run it. Have a separate CI job run your tests, and require that job in branch protection. `/dev-team:ci-cd setup` helps you create one.

This repo must be public for the workflow to download the plugin with no extra credentials.

## Learning journal

Progress is stored in a separate **private** repo at `~/learning-journal`, or wherever `$MENTOR_JOURNAL` points. The mentor offers to create it the first time. Give it a private GitHub remote, and clone it on each machine.

## Add a skill

Ask Claude to `/toolbox:save-skill` something you just worked out, or add it by hand:

```
plugins/<plugin>/skills/<skill-name>/SKILL.md
plugins/<plugin>/agents/<agent-name>.md
```

Run `./scripts/validate.sh`, commit and push. Then run `./install.sh` on your other machines.

Plugins leave out `version` on purpose, so that every commit counts as an update. The validator warns about this, which is fine.

## Credits

The debugging, testing and review-response guidance is adapted from ideas in [Superpowers](https://github.com/obra/superpowers) by Jesse Vincent (MIT).
