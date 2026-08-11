# Share-out prose

Applies to text that leaves the session: PR descriptions, commit messages, replies to
reviewers, tickets, and any document or artifact written to be read later, by the user or by
their team. Chat replies inside the session follow the output style instead. If a destination
has its own voice rule, that rule wins.

Cut the first draft to about a quarter. Delete every sentence that only proves you did the
work.

Plain language. Rewrite a sentence when any of these is true, without waiting to be told:

- Its subject and verb are more than about ten words apart.
- It stacks more than one subordinate clause, or more than one negation.
- It uses a term, acronym, or proper noun before defining it.
- A pronoun points back to something in an earlier sentence.
- It runs past about thirty words.

No hard line breaks inside a paragraph. Let it wrap.

Nothing the reader cannot see. Assume the widest audience the text could plausibly reach, and
cut anything that depends on access you have and they may not: ticket IDs, plan and scratch
filenames, branch names, internal tool or channel names, and any reference to what happened
in this session. If the detail matters, state it in full rather than pointing at it. A citation
counts: name the source and attach the link, at the claim rather than in a list at the end.

The "why" belongs here rather than in a code comment. A PR description and a commit message
are permanent, and a git blame will surface them.

With a commit message, list the files to stage and flag anything incidental sitting in the
diff: lockfiles, debug logging, scratch files.
