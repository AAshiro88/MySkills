# Ponytail Help

Display this reference card when asked (respond in **Traditional Chinese** per `AGENTS.md`, unless another language is requested). One-shot, do NOT change mode, write flag files, or persist anything.

## Levels

| Level | Trigger | What changes |
|-------|---------|--------------|
| **Lite** | "ponytail lite" | Build what was asked, name the smaller option in one line. |
| **Full** | default | The smallest complete change, note untested non-trivial logic (without adding or running unrequested tests per `AGENTS.md`), and a reply that names what was skipped and any risk. |
| **Ultra** | "ponytail ultra" | Also questions the request and pushes back before building. |

The level holds for the rest of the session. "stop ponytail" or "normal mode"
ends the mode; "ponytail" brings it back.

## Files

| File | Trigger | What it does |
|------|---------|--------------|
| `review.md` | "ponytail review", "is this over-engineered" | Lean-focused quality review of a change (general PR reviews use `code-review-skill`). |
| `audit.md` | "ponytail audit", "find bloat", "what can I delete" | The same lean-focused review for the whole repo, ranked. |
| `debt.md` | "list the shortcuts", "ponytail debt" | Harvest `shortcut:` comments into a tracked ledger. |
| `gain.md` | "what does ponytail save", "ponytail gain" | Measured-impact scoreboard: less code, less cost, more speed. |

All four are one-shot reports: they read and report, they change no code.

## The marker

Deliberate shortcuts are left as `shortcut: <限制上限>，<何時需升級>` (Traditional Chinese description after the `shortcut:` prefix).
`debt.md` collects them so "later" does not become "never".
