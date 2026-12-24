---
name: debug
description: Find the root cause of a bug, failing test or unexpected behavior before changing any code. Use when something is broken and the cause isn't already proven, or when an earlier fix didn't work.
argument-hint: "[what is going wrong] [--coach]"
---

# Debug

Problem: $ARGUMENTS

Don't change the code to fix anything until you can say what the cause is and point to the evidence. Being in a hurry is a reason to follow this, because guesses cost more time than they save.

1. **Reproduce it.** Read the whole error, then find the smallest command or steps that show the problem every time. If it only happens sometimes, record what differs between runs. If you can't reproduce it, collect more evidence instead of guessing.
2. **Narrow it down.** Check what changed recently (`git log`, `git diff`, `git bisect`). Compare with a similar case that works. When several parts are involved, look at the data crossing each boundary to see where it first goes wrong.
3. **Trace it to the source.** Follow the bad value back to where it was created. The line that crashes is often not the line that is wrong.
4. **Test one theory at a time.** State it as "X causes this because Y", along with what you would see if it were false. Check it with the smallest experiment. If it's wrong, undo the experiment before trying the next one.
5. **Fix the cause.** Write a test that fails because of the bug and watch it fail. Make one change, then run that test and the full suite. Look for the same mistake elsewhere, and report what you find.
6. **Clean up** temporary logging and experiments.

After three failed fixes, stop. The problem is probably in the design or in an assumption, so explain what you have learned and discuss it with the user before trying again.

Report the cause, the evidence, the fix, and the results you saw. If you didn't find the cause, say so, and list what you ruled out. Label a workaround as a workaround.

## Coaching

With `--coach`, or when the user wants to learn, let them drive. Ask what they expect, what they see and what they would check next, one question at a time. Give a hint when they are stuck, and leave the fix to them unless they ask for it.
