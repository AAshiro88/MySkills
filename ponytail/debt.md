# Ponytail Debt

Every deliberate ponytail shortcut is marked with a `shortcut:` comment naming
its ceiling and upgrade path (older code may say `ponytail:`). This collects them into one ledger so a deferral
can't quietly become permanent.

## Scan

Grep the repo for comment markers, skipping `.git` and everything the
`.gitignore` files ignore (dependencies, build output, caches, in any stack):

`git grep --no-index --exclude-standard -nE '(#|//|/[*]) ?(shortcut|ponytail):'`  (add other comment prefixes if your stack uses them)

If the user names their own marker word, grep for that word instead.

Each hit is one ledger row. The comment prefix keeps prose that merely mentions
the convention out of the ledger. Skip hits that are not a deferral, like a note
about a keyboard shortcut.

## Output

**一律使用繁體中文輸出報告**（除非使用者明確指定其他語言）。

One row per marker, grouped by file:

`<file>:<line>｜簡化內容：<簡化項目>｜上限：<限制上限>｜升級條件：<何時需升級>`

The convention is `shortcut: <限制上限>，<何時需升級>`（支援半形逗號 `,` 或全形逗號 `，` 分隔），pull the ceiling and the trigger straight from the comment. Want an owner per row too? Add `git blame -L<line>,<line>`.

Flag the rot risk: any marker comment that names no upgrade path or
trigger gets a `無升級條件（no-trigger）` tag, those are the ones that silently rot.

End with `共 <N> 個標記，其中 <M> 個缺少升級條件。` Nothing found: `無捷徑技術債標記。`

## Boundaries

Reads and reports only, changes nothing. Only write the ledger to a file (e.g. `PONYTAIL-DEBT.md`) when the user explicitly requests file persistence. One-shot.
