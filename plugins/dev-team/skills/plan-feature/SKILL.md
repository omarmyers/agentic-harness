---
name: plan-feature
description: Turn an idea or large feature into an agreed spec with small, reviewable tasks. Use when the user wants to discuss, scope, design or plan something before building it.
---

# Plan a feature

The result is one file, `docs/specs/<slug>.md`, that an implementer with no memory of this conversation could build from.

## Process

1. **Understand.** Read the README, CLAUDE.md, existing specs and the relevant code. Then ask about the problem, who has it, what success looks like, and what is out of scope. Ask a few questions at a time, and only ones the repo can't answer.
2. **Compare approaches.** Give two or three realistic options with the tradeoff that matters for each, and recommend one. If only one is sensible, say so.
3. **Prototype when talking can't settle it.** Some questions, such as whether a control feels good or a library is fast enough, need something to try. Suggest a throwaway prototype, naming the one question it answers, how to judge the result, and a time limit. It lives outside the main code or on a branch that is never merged, and needs no tests. Write what it taught you into the spec, then build the real version fresh.
4. **Slice.** Split the work into tasks that each fit in one pull request and leave the project working. Put the riskiest or most uncertain task first. In a new project, make the first task a walking skeleton: the thinnest version that runs end to end, with one test and a CI workflow that runs the project's checks on every pull request. If an existing project has no CI, say so and suggest adding it to the first task.
5. **Write the spec** once the user agrees with the direction, then ask them to check it.

## Spec format

```markdown
# <Feature>

Status: draft | agreed | done

## Problem
Who has it and why it matters.

## Scope
What is included, and what is deliberately left out.

## Approach
The chosen design, the alternatives considered, and why they lost.

## Tasks
### 1. <Task>
What to change and where.
Acceptance criteria:
- [ ] An observable behavior that a test or a person can check

## Open questions
```

"Handles errors well" is not an acceptance criterion. "Returns 400 with a message when the email is missing" is.

Scale to the work: a one-PR feature needs half a page.
