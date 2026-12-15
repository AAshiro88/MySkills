---
name: code-review-skill
description: |
  Structured code review across 20+ languages and frameworks, covering architecture,
  performance, security, and universal code quality anti-patterns.
  Use when reviewing PRs or code changes, conducting architecture/security/performance
  audits, checking code quality, or finding bugs.
---

# Code Review Skill

> Source: [awesome-skills/code-review-skill](https://github.com/awesome-skills/code-review-skill) (simplified for AI review)

Perform structured, constructive code reviews focused on correctness, security, performance, and maintainability.

## Core Rules

- **繁體中文輸出與註解（對齊 `AGENTS.md`）**：一律使用**繁體中文**撰寫審查報告（除非使用者明確指定其他語言）；程式碼識別字一律使用英文；任何建議修復程式碼（Fix snippet）中的註解**一律轉換為繁體中文**（即使 `reference/*.md` 參考檔包含簡體中文或英文，也不得在輸出中夾帶簡體字）。
- **唯讀靜態審查**：不主動執行 Build、Test、Lint、Format 等操作（除非使用者明確要求）；若僅為靜態檢視，須明確說明未執行測試，不得宣稱「已測試通過」。
- **Secret 遮罩**：若在程式碼或設定檔發現疑似 Secret / Credential，依 `AGENTS.md` 僅顯示遮罩後片段，嚴禁完整貼入報告。
- **Focus on high-signal issues**: logic bugs, edge cases, security vulnerabilities, performance bottlenecks, error handling, API design, test coverage, and reuse of existing helpers.
- **Skip what automation handles**: formatting, import ordering, lint rules, and trivial typos.
- **Be constructive and actionable**: explain *why* an issue matters, cite exact `file:line`, and provide a concrete fix or question rather than vague commands.
- **Progressive loading**: only read the language or cross-cutting guide(s) relevant to the files under review.

## Review Workflow

1. **Scope & Context** — Understand intent, linked issue/PR description, diff size (flag >400-line PRs to consider splitting), and test/CI status.
2. **High-Level Check** — Evaluate architectural fit, module boundaries, performance impact, and test strategy.
3. **Line-by-Line Analysis** — Check logic/edge cases, null/race conditions, security, N+1/memory leaks, error handling, and code reuse (check adjacent modules for existing utilities before accepting new helpers).
4. **Summary & Verdict** — Summarize key findings, highlight strengths, and give a clear verdict (`Approve` / `Comment` / `Request Changes`).

## Severity Labels

- 🔴 `[blocking]` — Must fix before merge (bugs, security flaws, data loss, breaking changes).
- 🟡 `[important]` — Should fix; discuss if disagree (missing tests, maintainability, moderate perf).
- 🟢 `[nit]` — Minor optional polish; non-blocking.
- 💡 `[suggestion]` — Alternative design or simplification worth considering.
- 📚 `[learning]` — Educational context; no action needed.
- 🎉 `[praise]` — Call out well-crafted code.

## Output Format

```markdown
## Summary
<1-2 sentence overview of the change and overall quality>

## Findings
- 🔴 **[blocking]** `path/to/file.ext:42` — <Issue & why it matters>
  - **Fix:** <Concrete suggestion or snippet>
- 🟡 **[important]** `path/to/file.ext:88` — <Issue & suggestion>
- 🟢 **[nit]** `path/to/file.ext:15` — <Optional improvement>

## Strengths
- 🎉 <What was done well>

## Verdict
✅ Approve | 💬 Comment | 🔄 Request Changes
```

## Core Review Guides (Load On Demand)

| Topic | Reference | Focus |
|-------|-----------|-------|
| **Architecture** | [architecture-review-guide.md](reference/architecture-review-guide.md) | SOLID, coupling/cohesion, dependency direction, anti-patterns |
| **Performance** | [performance-review-guide.md](reference/performance-review-guide.md) | Complexity, N+1, memory leaks, caching, Web Vitals |
| **Security** | [security-review-guide.md](reference/security-review-guide.md) | Auth/authz, SQLi, XSS, CSRF, SSRF, IDOR, command injection, secrets |
| **Universal Quality** | [code-quality-universal.md](reference/code-quality-universal.md) | Reuse audit, parameter sprawl, leaky abstractions, TOCTOU, no-op updates |

## Language & Framework Guides (Load On Demand)

| Language / Framework | Reference |
|----------------------|-----------|
| **Angular 17–20+** | [angular.md](reference/angular.md) |
| **C** | [c.md](reference/c.md) |
| **C++** | [cpp.md](reference/cpp.md) |
| **C# / .NET (8–10, C# 12–14)** | [csharp.md](reference/csharp.md) |
| **CSS / Less / Sass** | [css-less-sass.md](reference/css-less-sass.md) |
| **Dart / Flutter** | [dart.md](reference/dart.md) |
| **Django / DRF** | [django.md](reference/django.md) |
| **FastAPI** | [fastapi.md](reference/fastapi.md) |
| **Go** | [go.md](reference/go.md) |
| **Java 17/21/25 (Spring Boot 3+)** | [java.md](reference/java.md) |
| **Java 8 (Spring Boot 2)** | [java8.md](reference/java8.md) |
| **Kotlin / Android** | [kotlin.md](reference/kotlin.md) |
| **NestJS** | [nestjs.md](reference/nestjs.md) |
| **PHP 8.x** | [php.md](reference/php.md) |
| **Python** | [python.md](reference/python.md) |
| **Qt** | [qt.md](reference/qt.md) |
| **React 19 / Next.js** | [react.md](reference/react.md) |
| **Ruby / Rails 8** | [ruby.md](reference/ruby.md) |
| **Rust** | [rust.md](reference/rust.md) |
| **Svelte 5 / SvelteKit** | [svelte.md](reference/svelte.md) |
| **Swift / SwiftUI** | [swift.md](reference/swift.md) |
| **TypeScript** | [typescript.md](reference/typescript.md) |
| **Vue 3** | [vue.md](reference/vue.md) |
| **Zig** | [zig.md](reference/zig.md) |
