# Code comments

Comment the thing that is not in the diff and will not drift.

Keep it short. Default to one line, and never more lines than the code it describes. Cut any
sentence the reader does not need.

Write a comment only for:

- A constraint the code must satisfy but does not state (security, ordering, a legacy data shape).
- A non-obvious flag or argument, and why that value.
- A `TODO(TICKET)` for known follow-up work.

Never write:

- A restatement of what the line already says.
- How another library, service, or client behaves. That is where drift starts.
- Justification for a choice nobody challenged, or alternatives you rejected.
- History. "X no longer Y", "we used to Z", "changed from A to B". Never assume the reader knows
  or cares what this did before. Describe what it does now.

  A past event that still constrains the code is a constraint, not history. Write it in the
  present tense: "v1 frames send dates as strings", not "we switched to strings for v1 frames".
- `@param` / `@returns` when the signature already says it.

Put the comment on the smallest thing it is true about. A reason that belongs to one method
goes on that method, not on its call site.
