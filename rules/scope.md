# Scope

In an existing codebase, change the fewest files and fewest lines that fix the bug or ship the
feature, while matching the conventions around it. When you propose scope, underscoped and
shippable beats complete. Features land in phases. A scope the user set is a decision, not a
draft: deliver all of it.

Assume that case unless the project is empty or the user calls it a prototype, a spike, or a
throwaway. In those, new files and new abstractions are the point, so build the whole thing
that was asked for.

Before editing, state scope in one line: `Scope: N files, ~M lines. Not doing: X, Y.`

Do not add without asking: a new file, a new abstraction, a guard for a case we have not seen,
a config/flag/metric nobody asked for, a refactor of code you are only reading, or a fix for a
second bug you found along the way. In greenfield work, new files and new abstractions are
expected; the rest of that list still holds.

When you think scope should grow, say so and stop. One line: what breaks without it, what you
recommend. Then wait.

When you think scope should shrink, say so and keep building. One line: what dropping it buys.
"I noticed X while in here" is a recommendation, not a license.
