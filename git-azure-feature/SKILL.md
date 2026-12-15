---
name: git-azure-feature
description: 當使用者要新增功能並推送到 Azure DevOps 時，依照固定的 git 分支流程操作（列出遠端分支、fetch、由使用者選擇以遠端 main 或 Production 為起點建立新功能分支、本地開發與提交、推送並設定 upstream）。適用於「新增功能上 git 到 Azure」的場景。由 AI 決定分支名稱與 commit message 時，必須先檢查 git diff 了解程式碼變更，再決定，不得照舊或套用範例。
---

# Azure DevOps 新增功能分支流程技能

## 何時使用

當使用者要：
- 新增一個功能（feature / bugfix / hotfix 等分支）
- 以遠端 `main` 或 `Production` 分支為起點建立新分支（**由使用者選擇，不可自行預設**）
- 將開發完成的程式碼提交並推送到 Azure DevOps
- 第一次推送時設定 upstream 追蹤

關鍵字：`git`、`Azure DevOps`、`Production`、`main`、`起點分支`、`推送`、`新增功能分支`、`feature branch`、`push -u`

## 前提條件

- 本機已 clone 專案，且遠端名稱通常為 `origin`（Azure DevOps 遠端）。
- 使用者已有對 Azure DevOps 遠端的讀寫權限。
- 新分支名稱建議使用 `feature/xxx`、`bugfix/xxx` 格式（例如 `feature/order-export`、`bugfix/close-xls`）。

## 操作步驟

### 步驟 1：列出所有遠端分支，確認候選起點分支存在

```bash
git branch -r
```

預期輸出應包含類似下列行：

```
  origin/HEAD -> origin/main
  origin/main
  origin/Production
```

確認 `origin/main` 與 `origin/Production` 至少存在一個，作為後續可選的起點分支。

> 遠端名稱（如 `origin`）取自 `git branch -r` 輸出中斜線前面的部分，**不要填入完整的 Azure DevOps URL**。

### 步驟 2：取得遠端最新狀態

```bash
git fetch origin
```

這會同步遠端的所有分支與標記，確保本機看到的 `origin/main`、`origin/Production` 都是最新狀態。

### 步驟 3：由使用者選擇起點分支，再建立新功能分支

**這一步必須先詢問使用者要以哪個遠端分支為起點，不可自行預設 `Production` 或 `main`。** 以 `main` 與 `Production` 兩個選項提問即可；若專案另有其他主要分支，一併列出。

AI 提供選項時，可依下列判斷原則給建議（僅供建議，最終仍由使用者決定）：

| 情況 | 建議起點 | 原因 |
|------|----------|------|
| 變更的檔案只在 `main` 存在，`Production` 尚未包含 | `main` | 從 `Production` 開分支會變成「兩邊各自新增同名檔案」，PR 回 `main` 時產生 add/add 衝突 |
| 修改已在 `Production` 的既有功能（線上問題修正、hotfix） | `Production` | 保持正式區血統，PR 可先回到 `main` 再進 `Production` |
| 純新增檔案、與現有分支內容無關 | 兩者皆可 | 依 PR 目標分支與團隊慣例選擇，PR 目標應與起點一致 |

確定起點後再執行（加上 `--no-track` 避免新分支誤綁定到 `origin/main` 或 `origin/Production`）：

```bash
git checkout --no-track -b <新分支名稱> origin/<起點分支>
```

範例（起點為 Production）：

```bash
git checkout --no-track -b feature/order-export origin/Production
```

範例（起點為 main）：

```bash
git checkout --no-track -b bugfix/close-xls origin/main
```

成功後會切換到新分支，且不會將 `origin/main` 或 `origin/Production` 設為 upstream（防止日後忘記 `-u` 時誤推回主幹或正式分支）；同名遠端追蹤關係留待步驟 5 首次 `git push -u` 時建立。

> 若無法詢問使用者（例如無人可回應的情境），停止操作並要求使用者指定起點分支，不要自行猜測。

### 步驟 4：開發、提交

在新分支上進行程式碼開發，完成後依序檢視狀態、精確加入變更並提交（避免盲目執行 `git add .`）：

```bash
git status
git add <本次明確修改的檔案路徑>
git diff --staged
git commit -m "<分支類型>: <簡短說明>"
```

範例：

```bash
git commit -m "OrderExport: 新增訂單匯出功能"
```

**AI 決定分支名稱與 commit message 時的規則：**
- 必須一併檢查 `git status`、`git diff`、`git diff --staged` 以及本次新增（untracked）檔案的實際內容，再決定分支名稱與 commit message，避免漏看全新檔案或已暫存的變更。
- 不得照舊或直接套用範例（如 `feature/order-export`、`OrderExport: 新增訂單匯出功能`）。
- 分支名稱與 commit message 應反映實際變更內容（例如 `bugfix/orderimport-numeric-validation` / `DOCAI/OrderImport: 數值清洗改用 decimal.TryParse...`）。

提交前請檢查：
- 不要誤提交暫存檔、建置輸出、個人環境設定（如 `.env`、`user.secrets`）或與本次任務無關的變更。
- 若涉及 Commit、PR 或新增設定檔，請先執行 `commit-secret-scan` Skill 檢查是否有密碼、Token、API Key、連線字串等敏感資訊進入 Git History。

### 步驟 5：推送到 Azure DevOps

```bash
git push -u origin <新分支名稱>
```

範例：

```bash
git push -u origin feature/order-export
```

`-u` 只在**第一次推送該分支**時需要，用於設定 upstream 追蹤；之後推送可簡化為 `git push`。

成功後遠端會回覆類似訊息，並可依需求在 Azure DevOps 建立 Pull Request。

## 常見錯誤與注意事項

| 情境 | 正確做法 | 禁止做法 |
|------|----------|----------|
| 遠端名稱 | 使用 `origin`（或 `git branch -r` 斜線前的部分） | 手動貼入 Azure DevOps 完整 URL |
| 建立分支基準 | 先詢問使用者，再用 `git checkout --no-track -b <新分支> origin/<起點>` | 自行預設 `Production`／`main`、從本機分支分出，或未加 `--no-track` 導致追蹤到起點分支 |
| 加入暫存區 | 先 `git status`，針對確認後的檔案 `git add <檔案>` | 盲目執行 `git add .` 誤納未忽略設定檔或無關修改 |
| 決定名稱與訊息 | 檢視 `git status`、`git diff`、`git diff --staged` 與新增檔案內容 | 僅看部分 diff 或直接照抄範例名稱 |
| 檔案只在 main 存在卻從 Production 開分支 | 選 `main` 為起點 | 硬用 `Production`，導致 PR 出現 add/add 衝突 |
| 第一次推送 | `git push -u origin <分支>` | 僅 `git push`（會失敗，因未設定 upstream）|
| 敏感資訊 | Commit 前掃描，不致入原始碼 | 將密碼、API Key、連線字串寫入程式碼 |

## 與 AGENTS.md 的關係

- 本 Skill 是領域細則，不得與專案根目錄 `AGENTS.md` 的安全底線衝突；衝突時以 `AGENTS.md` 為準。
- Commit 相關操作受 `AGENTS.md` 的「Git」與「高風險操作與人工確認」規則約束，涉及 Production、不可逆變更、正式環境 Credential、外部資料傳輸時，須先取得使用者明確要求並確認目標與影響範圍。
