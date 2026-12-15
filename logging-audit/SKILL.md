---
name: logging-audit
description: 新增或修改 Logging、Audit Log、Error Handling、錯誤回應（Error Response）、例外處理，或需決定哪些資訊可寫入 Log 時，務必使用此 Skill。
---

# Logging / Audit

- Log 不得包含完整 Password、Token、Cookie、API Key、Connection String、HTTP Header（`Authorization`、`Cookie`、`Set-Cookie`、`X-Api-Key`）、重設連結／驗證碼、敏感個資（PII）或其他 Secret；必要時 Mask、Hash 或排除。
- 禁止將未過濾的完整 Request Body、含敏感欄位的 Entity 物件或完整環境變數直接序列化寫入 Log。
- **Log Injection 防護**：將不受信任輸入寫入文字 Log 前須清除或轉義換行字元（`\r`、`\n`）與控制字元，或優先採用結構化 Logging（如 `ILogger` 訊息範本參數化記錄）。
- Authentication、Authorization、重要資料異動、管理員操作與高風險操作應有適當 Audit Log。
- Audit Log 至少能辨識時間、操作者、操作類型與目標範圍，依專案需求記錄結果。
- 不可讓一般使用者任意修改或刪除安全 Audit Log。
- Production Error Response 不應暴露 Stack Trace、Connection String、SQL、File Path、Internal Host 或其他內部資訊。
- 詳細錯誤保留在受保護的 Server Log，而非回傳給 Client。
- 依 `AGENTS.md` 不刪除既有 Audit Log 或錯誤處理來解決表面上的錯誤。
