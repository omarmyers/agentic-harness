---
name: save-skill
description: Save a new or existing skill or agent into the agentic-harness repo so it can be installed on other machines and projects. Use when the user wants to keep, store or share a workflow, prompt or skill they made.
argument-hint: "[skill path or description]"
---

# Save a skill to the harness

What to save: $ARGUMENTS

1. **Find the harness clone.** Use `$AGENTIC_HARNESS_DIR`, or `~/projects/agentic-harness`. Check that it has `.claude-plugin/marketplace.json` with the name `agentic-harness`; if not, ask where it is. The copy under `~/.claude/plugins/` is a cache, so never edit that one.
2. **Get up to date.** If the clone has a remote and no uncommitted changes, run `git pull --ff-only`.
3. **Choose the plugin.** Use `dev-team` for the plan, build and review workflow, `mentor` for learning, and `toolbox` for everything else. Suggest a new plugin only when the skill should be installable on its own. A new plugin needs its own `.claude-plugin/plugin.json` and an entry in `marketplace.json`.
4. **Check for overlap** with existing skills. Prefer improving one to adding a near-duplicate.
5. **Write** `plugins/<plugin>/skills/<name>/SKILL.md`, along with any files it uses. The description must say what it does and when to use it, because that is what Claude matches on. Replace machine-specific paths, and remove secrets and private project details.
6. **If the skill came from someone else,** read all of it, including scripts, before copying it. Tell the user about anything that runs commands or sends data out, and keep its license.
7. **Validate** with `claude plugin validate <harness>`.
8. **Show the user the result** and ask before committing and pushing. Once pushed, other machines get it by running `./install.sh` again.
