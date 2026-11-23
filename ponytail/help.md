# Ponytail Help

Display this reference card when asked. One-shot, do NOT change mode, write
flag files, or persist anything.

## Levels

| Level | Trigger | What changes |
|-------|---------|--------------|
| **Lite** | "ponytail lite" | Build what was asked, name the smaller option in one line. |
| **Full** | default | The smallest complete change, a check where the logic needs one, and a reply that names what was skipped and any risk. |
| **Ultra** | "ponytail ultra" | Also questions the request and pushes back before building. |

The level holds for the rest of the session. "stop ponytail" or "normal mode"
ends the mode; "ponytail" brings it back.

## Files

| File | Trigger | What it does |
|------|---------|--------------|
| `review.md` | "review this", "review my PR" | Quality review of a change: bugs, security, load, missing tests, speed, what to cut. Each finding says what goes wrong and how to fix it. |
| `audit.md` | "audit this codebase" | The same review for the whole repo, ranked. |
| `debt.md` | "list the shortcuts" | Harvest `shortcut:` comments into a tracked ledger. |
| `gain.md` | "what does ponytail save" | Measured-impact scoreboard: less code, less cost, more speed. |

All four are one-shot reports: they read and report, they change no code.

## The marker

Deliberate shortcuts are left as `shortcut: <the limit>, <when to upgrade>`.
`debt.md` collects them so "later" does not become "never".
