---
name: cryptography
description: 撰寫或修改密碼儲存與驗證、Password Hash、加密 / 解密、簽章、Key Management、Token / Reset Code / Session Secret 產生、隨機數，或任何 Encryption / Hashing 流程時，務必使用此 Skill。
---

# Cryptography

- 密碼不得使用 MD5、SHA-1 或自製 Hash 方式儲存。
- Password Hash 使用專門的演算法，例如 Argon2、bcrypt、scrypt，或專案既有且安全的 Password Hasher（C# / .NET 使用 `ASP.NET Core Identity PasswordHasher` 或 Argon2/bcrypt；Python 使用 `argon2-cffi` / `bcrypt`）。
- 不自行設計加密演算法；對稱加密優先採用具備完整性驗證的 AEAD 模式（例如 C# / .NET `AesGcm`、Python `cryptography` AEAD 介面），禁止使用 `ECB` 模式或未搭配 HMAC/驗證的 `CBC` 模式。
- 需要密碼學隨機性時，使用安全亂數來源（Python `secrets`、C# / .NET `System.Security.Cryptography.RandomNumberGenerator`、Node.js `crypto.randomBytes`）；不使用一般 Pseudo-random Generator 產生 Token、Reset Code、Session Secret 等安全敏感值。
- 嚴禁將 Key、Salt、Pepper、IV / Nonce 或憑證密碼硬編碼於原始碼、測試檔案或寫入 Log（見 `AGENTS.md`）。
- 不在未理解 Key Management、IV / Nonce（不可重複使用同一 Nonce）、Mode、Rotation 與 Storage 的情況下自行修改加密流程。
- 修改既有 Encryption / Hashing 流程時，必須考慮舊資料相容性與 Migration；核心機制的修改須符合 `AGENTS.md` 的相容性與確認規則。
