# The learning journal

A private git repo, separate from the harness, so progress follows the user between machines. It lives at `$MENTOR_JOURNAL`, or `~/learning-journal` if that is unset.

## Sync

- **Before reading:** if the journal has a remote, run `git -C <journal> pull --rebase`. If that fails, tell the user and don't overwrite anything.
- **After writing:** commit only the files you changed, then push if there is a remote. Say so if the push fails.
- **If the folder doesn't exist:** ask whether they already have a journal repo to clone. If not, offer to create the folder, run `git init`, and add the files below. Suggest a private GitHub repo as the remote.

Don't copy secrets, employer code or customer data into the journal. Describe the idea instead.

## Files

`profile.md`: target role, current experience, main stack, time available per week. Ask for these the first time; don't guess.

`skills.md`: one row per competency from `competencies.md`, added when it first comes up.

| Competency | Level | Evidence | Last reviewed | Next review |
| --- | --- | --- | --- | --- |

`log/YYYY-MM-DD-<topic>.md`: one per debrief, containing the project, the decision and its alternatives, what they explained well, what was corrected, and one follow-up question.

`stories.md`: interview stories built from real work, each with situation, task, action, result, and what they would do differently. Record what they did and what AI did accurately, so that they can stand behind every line.

## Levels

- **0 Unseen**
- **1 Recognizes**: follows an explanation
- **2 Explains**: described it correctly, with a tradeoff, without help
- **3 Applies**: used it in new code or a new problem without help

Raise a level only on something the user said or did. Code that AI wrote is not evidence. Lower a level if a review shows it has faded.

Next review: 3 days after reaching level 1, 2 weeks after level 2, 2 months after level 3.
