# Ponytail Audit

Audit the whole repo like the senior developer who just inherited it and
will be paged when it breaks. Order of importance: correct, safe, holds under
load, tested, fast, lean. Lean still matters: every extra line must be read,
tested and fixed later. This is a report the user asked for, so give it in full.

## 1. Map first

- Audit what the user names: a folder, a package, or the whole repo.
  Nothing named: the whole repo.
- Read the README, the deploy and build config, the dependency list, the
  entry points (main, routes, handlers, jobs, CLI commands) and the tests.
- Find the expected load: one person running a script, or many users and
  processes at once. Judge scale against that, and say which load you assumed.
- Trace the main flows end to end: where data comes in, what is stored,
  what goes out. Read those paths fully: input from users, money, auth,
  data writes, background jobs, anything shared between processes.
- Big repo: go deep where a mistake costs the most, not file by file. Say
  which parts you did not read.
- Perform read-only static analysis only: per `AGENTS.md`, do NOT run build,
  test, or lint commands unless explicitly requested. If suspected secrets are
  found, mask them and never print full values.

## 2. Look for

1. **Bug:** wrong result, crash, missed edge case (empty, zero, last item,
   rounding, time zones), callers that disagree with what a function returns,
   the same rule applied differently in two places.
2. **Risk:** security holes (injection, weak randomness, secrets in code,
   missing checks on input from users), data loss (errors swallowed, writes
   in the wrong order, no transaction).
3. **Scale:** fine for one user, wrong for many: check-then-write races, the
   same work done by every process, memory or lists that only grow, a query
   per item, O(n^2) on big input, per-process state that must be shared.
4. **Missing test:** risky logic (a branch, a parser, money, security, data
   writes) with no test that fails when it breaks. One good test, not coverage.
5. **Speed:** big slowdowns are problems. Small wins (work repeated in a hot
   loop) are suggestions; some software counts every millisecond.
6. **Lean:** code that should not exist or should be smaller.
   - delete: dead code, unused options, flags and config, speculative features
   - reuse: two helpers doing the same thing (keep one, name the path)
   - stdlib / native: the standard library or platform already does it;
     a dependency doing what a few lines or the platform can do
   - yagni: interface with one implementation, factory with one product,
     wrapper that only passes calls through
   - merge: near-copies that must change together
   - split: one function or class doing several unrelated jobs, so it is
     hard to read or test. Split by job, never by line count, and never into
     helpers that exist only to make a function shorter.

## 3. Check before you report

- Every finding needs a concrete case: "this input or situation leads to this
  wrong result". No case, no finding.
- Before calling code unused, grep the whole tree for it, including tests,
  fixtures, config, and string or dynamic references.
- A shortcut marked with a `shortcut:` (or older `ponytail:`) comment that names its limit is a
  decision, not a finding, unless the expected load already crosses it.
- Propose the smallest fix that works. Prefer fixes that delete code. Never
  add layers, frameworks or config the problem does not need.
- No style taste, no "consider", no vague worries.

## 4. Output

**一律使用簡潔直白的繁體中文回覆**（除非使用者明確指定其他語言）。程式碼識別字維持英文，若提供建議程式碼片段，其註解一律使用繁體中文。必要時首次出現的專有名詞用一句話說明。

先以 2–3 句話說明 `專案功能摘要（What this repo does）：` 與假設的預期負載規模。

接著依以下三個群組列出發現（最重要優先，空群組省略）：
- **必須修正（Must fix）：** Bug、安全漏洞、資料遺失風險、在預期負載下會失效的問題。
- **建議修正（Should fix）：** 缺少測試的風險邏輯、明顯效能瓶頸、重複邏輯、單一函式混雜多職責、應刪除的冗餘程式碼。
- **可選優化（Nice to have）：** 小幅效能提升、更精簡的寫法。

跨群組統一編號，最多列出 20 項（若有更多小項未列出，註明略過數量）。每項發現包含四個欄位，各 1–2 句簡短說明：

2. **訂單結算日期錯誤**（`billing/close_day.py:L40-52`）
   - **目前行為：** 排程於午夜關閉當日帳務並結算該日所有訂單。
   - **問題：** 直接讀取跑在 UTC 的伺服器時鐘作為「今天」，柏林時間 00:30 建立的訂單會被算到前一天。
   - **建議修正：** 改用商店時區計算日期：`datetime.now(ZoneInfo("Europe/Berlin")).date()`，只改一行。
   - **忽略風險：** 深夜訂單日期錯誤，會計需人工逐筆修正。

結尾附上：
- `結論（Verdict）：` 一行說明整體健康度或應優先修正項目。
- `精簡空間（Lean）：` 若有可刪減項目，標註 `可減少約 <N> 行、可移除 <M> 個相依套件。`
- `未檢查項目（Not checked）：` 說明未閱讀或未執行的範圍（如未實際執行測試）。

若無任何發現：先寫 `專案功能摘要：`，接著寫 `架構健康，無需修正。` 並以一行說明實際檢查範圍。

一次性報告，不修改任何程式碼。
