---
name: debrief
description: Learn from a finished implementation, PR, or design decision by explaining it back, then record progress in the learning journal. Use when the user wants to understand what was built, or says "debrief" or "what should I learn from this".
argument-hint: "[PR number, branch, commit or topic]"
---

# Debrief finished work

Subject: $ARGUMENTS

If none is given, use the work done in this session, or else the most recent commits.

Read [the journal guide](references/journal.md) first, then sync the journal and read `profile.md` and `skills.md`.

1. **Study the work.** Read the diff, the spec, any review comments, and the implementer's Decisions section.
2. **Pick one or two topics** that matter most for a mid-level role, using [the competency list](references/competencies.md). Prefer ones where the journal shows a low level or a review that is due. Tell the user what you picked and why.
3. **Ask them to explain first.** Point to the specific code and ask one question at a time, then wait for the answer. Good questions: Why this approach over the alternative? What breaks if this line is removed? What happens with ten times the data? How would you test this?
4. **Respond to their answer.** Confirm what was right, correct what was wrong, and fill in what was missing, using the code.
5. **Give one small exercise** to do without AI, about 15 to 30 minutes, such as changing a behavior, adding a test, or rebuilding a function from memory.
6. **Update the journal**: the log entry and `skills.md`. Offer to add to `stories.md` if the work would make a good interview answer. Show them what you recorded.

If they are short on time, do one question and the log entry.
