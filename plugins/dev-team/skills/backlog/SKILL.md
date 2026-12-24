---
name: backlog
description: Turn an agreed spec into GitHub issues, or review and reprioritize the open ones. Use when the user approves a spec, wants tasks or issues created, or asks what is planned or most important.
argument-hint: "[spec path | review]"
---

# Manage the backlog

Request: $ARGUMENTS

The spec holds the reasoning and the issues hold status and priority. Don't copy status into the spec or design discussion into the issues.

If `gh auth status` fails or the repo has no GitHub remote, tell the user and leave the tasks in the spec.

## Create issues from a spec

1. **Check the spec.** The user must have agreed to it. Tasks without testable acceptance criteria go back to `dev-team:plan-feature`.
2. **Get the spec onto the default branch,** because issues link to it and the implementer needs a clean working tree. If it isn't there, set its status to `agreed` and ask whether to commit and push it directly or through a pull request. Commit only the spec.
3. **Look for duplicates** with `gh issue list --state all --limit 200 --json number,title,state,labels,milestone`.
4. **Choose the version.** Versions are GitHub milestones, such as `v0.1`. Use the one the user named, or suggest one that fits the existing milestones (`gh api 'repos/{owner}/{repo}/milestones?state=all'`). Skip this if the user doesn't want versions.
5. **Show the list and wait for approval:** title, version, priority, and what blocks each one. Create nothing until the user approves it.
6. **Create what is missing:** the labels `task`, `priority:high`, `priority:medium` and `priority:low`, and the milestone (`gh api 'repos/{owner}/{repo}/milestones' -f title=<version>`).
7. **Create the issues in dependency order,** so that blockers already have numbers. Give each one `task`, exactly one priority label and the milestone, and use this body:

```markdown
Spec: [<Feature>](<link to the spec on the default branch>), task <n>
Blocked by: #<number>, #<number>

## What
What to change and where, in a few sentences.

## Acceptance criteria
- [ ] ...
```

Leave out the `Blocked by` line when nothing blocks the issue. Pass the body with `--body-file` so that the shell doesn't alter it.

8. **Report** the issue numbers and links, and which one comes first. `/dev-team:next-task` in a normal session starts it.

If creation stops partway, list what exists and continue from there instead of starting over.

## Priorities

- **High**: other work depends on it, it settles the biggest risk, or something is broken for users now.
- **Medium**: needed for the feature to be useful.
- **Low**: could be dropped without hurting the goal.

If everything is high, nothing is. Push back.

Priority ranks work within a version. `/dev-team:next-task` finishes the current version before it starts the next, so an urgent issue belongs in the current milestone. New ideas go in a later milestone, or in none until they are planned.

## Review the backlog

List the open issues and point out what matters: priorities or versions that no longer fit the goal, finished milestones that are still open, blockers that are closed, vague or stale issues, and work that should be dropped. Recommend changes, then relabel, edit or close issues only after the user agrees.
