---
name: file-path-security
description: 撰寫或修改會讀寫檔案、處理使用者提供的檔名 / 路徑 / URL Path、檔案上傳、下載、解壓縮、Upload Directory 設定的程式時，務必使用此 Skill。
---

# File / Path 安全

- 所有使用者提供的檔案名稱、資料夾名稱、Path、URL Path 都視為不受信任。
- 防止 Path Traversal，例如 `../`、`..\`、Encoded Traversal、Symbolic Link 等。
- 讀寫檔案前確認實際 Canonical Path（如 `Path.GetFullPath` / `os.path.realpath`）仍位於允許的 Root Directory；**比對前綴時 Root 路徑必須確保帶有結尾目錄分隔符**（避免 `C:\app\uploads` 誤放行 `C:\app\uploads_secret`）。
- Windows 環境額外防範：路徑大小寫差異（需使用不區分大小寫比對）、UNC 網路路徑（`\\`）、跨磁碟機路徑、Alternate Data Streams（`:`）與保留裝置名稱（`CON`、`PRN`、`AUX`、`NUL`、`COM1` 等）。
- 不直接將使用者輸入作為任意檔案系統路徑；建議儲存時由 Server 重新產生安全檔名（如 UUID）。
- 不允許使用者控制的檔案覆蓋系統檔、設定檔、執行檔或其他非預期檔案；刪除或覆蓋既有檔案須符合 `AGENTS.md` 的確認規則。
- File Upload 必須檢查 Authentication / Authorization、大小、格式、Magic Bytes、檔名、儲存位置與執行權限；不可因副檔名而被信任為安全內容。
- 避免將 Upload Directory 設定為可直接執行 Script 的位置；檔案下載回應應安全處理 `Content-Disposition` 檔名並加上 `X-Content-Type-Options: nosniff`。
- 解壓縮（ZIP / TAR 等）必須逐筆驗證 Entry 目標 Canonical Path（防範 Zip Slip）並限制解壓後總大小、檔案數量與嵌套層數（防範 Zip Bomb）。
- 不因方便而使用任意檔案讀取、任意檔案寫入或任意路徑 Delete。
