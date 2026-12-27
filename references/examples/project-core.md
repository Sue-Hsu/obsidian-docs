# 核心專案範例：地圖與規格 (Core Project Examples)

本文件收錄專案開局、導航與規格契約的核心示範，供 AI Agent 依情境精準參考，避免載入不必要的其他領域內容。

---

## 範例一：中大型／多模組專案地圖（瘦身版＋冷熱分層索引）

適用情境：專案開局建立核心導航中樞、換窗接力斷點更新（不羅列歷史清單，僅保留熱區基線與模組索引表）。
對應範本：`resources/templates/專案地圖.md`
目標目錄：`2026-10_ecommerce-web/10 專案地圖/MAP-ecommerce-web.md`

### 檔案完整內容：

```markdown
---
類型: 專案地圖
專案: ecommerce-web
建立日期: 2026-10-01
修改日期: 2026-10-15
狀態: 使用中
密等: 內部使用
標籤:
  - 專案地圖
  - 專案/ecommerce-web
儲存庫: 'C:\Projects\ecommerce-web'
---
> [!FOCUS] 現況焦點指針 (Active Focus)
> - 當前目標里程碑：v1.0.0 核心購物車與金流結帳串接上線
> - 進行中任務卡：[[2026-10_ecommerce-web/60 協作任務/COLLAB-003-金流Webhook串接|COLLAB-003 金流Webhook串接]]
> - 最新中斷點：已完成藍新金流回傳簽章驗證演算法，停在訂單付款狀態異步更新邏輯 (`order.service.ts:48`)
> - 下一步行動：補齊資料庫交易樂觀鎖並撰寫單元測試驗證通過
> - 最新資安態勢：最新通過 SEC-005，全局 0 High，DAST 待複測，詳見 [[2026-10_ecommerce-web/70 資安審查/SEC-000-資安審查總覽|SEC-000]]

# MAP-ecommerce-web 專案地圖

本文件為 `ecommerce-web` 專案之熱區導航入口。未來點子記入 `BACKLOG-待辦清單.md`，已結案工單立即移入 `60 協作任務/已結案/`。

---

## 1. 專案概況
- 專案簡介：B2C 線上購物商城平台。
- 程式碼儲存庫 (Repo)：`C:\Projects\ecommerce-web`
- 主要技術棧：React, Next.js, TypeScript, Tailwind CSS, PostgreSQL
- 本地專案說明文件：`docs/PROJECT.md`

## 2. 系統基線（熱區，跨模組開發必讀）
- 系統架構與工程護欄：[[2026-10_ecommerce-web/50 專案文件/00 系統總覽/ARCH-系統架構與技術基線|ARCH 系統架構]]
- 共用資料與儲存契約：[[2026-10_ecommerce-web/50 專案文件/00 系統總覽/CONTRACT-共用資料與儲存契約|CONTRACT 共用契約]]
- 共用介面與互動契約：[[2026-10_ecommerce-web/50 專案文件/00 系統總覽/UI-共用介面與互動契約|UI 介面契約]]

## 3. 業務模組索引（熱區，按本次任務擇一讀取）
| 模組名稱 | 現行規格（SSOT） | 主要資料／介面層 |
|---|---|---|
| 購物車與結帳 | [[2026-10_ecommerce-web/50 專案文件/01 模組規格/SPEC-購物車與結帳\|SPEC-購物車與結帳]] | PostgreSQL + 藍新 Webhook |
| 商品與庫存 | [[2026-10_ecommerce-web/50 專案文件/01 模組規格/SPEC-商品與庫存\|SPEC-商品與庫存]] | PostgreSQL + Redis |

## 4. 活躍協作任務（僅列未結案工單）
| 任務卡 | 所屬模組 | 狀態 | 更新日期 |
|---|---|---|---|
| [[2026-10_ecommerce-web/60 協作任務/COLLAB-003-金流Webhook串接\|COLLAB-003 金流Webhook串接]] | 購物車與結帳 | 進行中 | 2026-10-15 |

## 5. 溫區與冷區入口（預設不主動讀取，按需調閱）
- 產品待辦清單（溫區）：[[2026-10_ecommerce-web/60 協作任務/BACKLOG-待辦清單|BACKLOG 待辦清單]]
- 變更紀錄（溫區）：[[2026-10_ecommerce-web/50 專案文件/02 維運與指南/CHANGELOG|CHANGELOG]]
- 資安態勢總覽（溫區）：[[2026-10_ecommerce-web/70 資安審查/SEC-000-資安審查總覽|SEC-000 資安審查總覽]]
- 歷史稽核軌跡（冷區）：`15 需求訪談/`、`20 研究/`、`60 協作任務/已結案/`
```

---

## 範例二：模組化產品規格書 (SPEC) - 含依賴契約、模組邊界與 ISO 廢棄標記

適用情境：中大型專案按業務領域切分規格，定義模組邊界、專屬契約、驗收標準 (AC) 與功能廢棄程序。
對應範本：`resources/templates/產品規格.md`
目標目錄：`2026-10_ecommerce-web/50 專案文件/01 模組規格/SPEC-購物車與結帳.md`

### 檔案完整內容：

```markdown
---
類型: 產品規格
專案: ecommerce-web
模組: 購物車與結帳
建立日期: 2026-10-01
修改日期: 2026-10-15
狀態: 使用中
密等: 內部使用
對應版本: "v1.0.0-rc2"
關聯PR: "#42"
依賴契約:
  - "[[2026-10_ecommerce-web/50 專案文件/00 系統總覽/ARCH-系統架構與技術基線]]"
  - "[[2026-10_ecommerce-web/50 專案文件/00 系統總覽/CONTRACT-共用資料與儲存契約]]"
  - "[[2026-10_ecommerce-web/50 專案文件/00 系統總覽/UI-共用介面與互動契約]]"
決策依據:
  - "[[2026-10_ecommerce-web/15 需求訪談/INTV-001-購物車與結帳訪談]]"
標籤:
  - 產品規格
  - 專案/ecommerce-web
---

# SPEC-購物車與結帳

> [!NOTE]
> Living Document 與變更管制原則：
> 1. 本文件為「購物車與結帳」模組之單一事實來源 (SSOT)，功能更新一律就地修訂。
> 2. 功能廢棄遵循 ISO 流程，於內文加註 `[已廢棄]` 標記並同步於 `CHANGELOG.md` 記錄。

## 1. 模組邊界與職責
- 負責範圍：會員購物車狀態、藍新金流與 LINE Pay 結帳串接、訂單狀態更新。
- 不負責範圍：商品主檔與庫存扣減規則（屬 `SPEC-商品與庫存`）、共用資料庫交易鎖規範（屬 `CONTRACT`）。

## 2. 功能規格與核心流程
- 會員購物車支援多裝置同步與結帳金額重算。
- 金流回傳 Webhook 需通過簽章驗證與冪等鍵檢查始可更新訂單狀態。

### 已廢棄歷史介面 (ISO 廢棄程序記錄)
> [!WARNING] [已廢棄] 訪客 Cookie 暫存購物車自 v1.0.0-rc1 起停用
> 原 `CartCookieStorage` 存在大小限制與資安弱點，已全面改由 `CartLocalStorageService` 與後端同步取代。

## 3. 驗收標準 (Acceptance Criteria, AC)
- [x] AC 1: 使用者能將商品加入購物車並順利完成結帳。
- [x] AC 2: 購物車資料在重新整理後維持保存。
- [ ] AC 3: 金流回傳 Webhook 簽章驗證正確性 100%。

## 4. 相關連結與追溯（冷區僅作追溯，開發時不需預讀）
- 決策依據（冷區）：[[2026-10_ecommerce-web/15 需求訪談/INTV-001-購物車與結帳訪談|INTV-001 購物車與結帳訪談]]
- 專案地圖：[[2026-10_ecommerce-web/10 專案地圖/MAP-ecommerce-web|專案地圖]]
```

---

## 範例三：SKILL 技能專案完整專案地圖

適用情境：專門用於開發 Antigravity / Codex Skill 專案的地圖結構（存放於 `※_SKILL/`）。
對應範本：`resources/templates/專案地圖.md`
目標目錄：`※_SKILL/2026-10_data-scraper/10 專案地圖/MAP-data-scraper.md`

### 檔案完整內容：

```markdown
---
類型: 專案地圖
專案: data-scraper
建立日期: 2026-10-01
修改日期: 2026-10-15
狀態: 使用中
密等: 內部使用
標籤:
  - 專案地圖
  - 專案/data-scraper
  - 類型/SKILL
儲存庫: 'C:\Projects\skills\data-scraper'
---

# MAP-data-scraper 技能專案地圖

> [!FOCUS] 現況焦點指針 (Active Focus)
> - 當前目標里程碑：v0.1.0 支援動態 SPA 頁面非同步資料擷取
> - 進行中任務卡：[[※_SKILL/2026-10_data-scraper/60 協作任務/DEV-002-動態渲染管線|DEV-002 動態渲染管線]]
> - 最新中斷點：已完成 Playwright 無頭瀏覽器驅動封裝，停在擷取重試等待機制
> - 下一步行動：執行單元測試並整合至 SKILL.md 指令集
> - 最新資安態勢：初次依賴與靜態掃描通過，全局 0 弱點，詳見 [[※_SKILL/2026-10_data-scraper/70 資安審查/SEC-000-資安審查總覽|SEC-000]]

---

## 1. 專案概況
- 技能名稱：data-scraper
- 技能儲存庫：`C:\Projects\skills\data-scraper`
- 核心功能：網頁靜態與動態資料結構化萃取。
- 本地專案說明文件：`docs/PROJECT.md`

## 2. 活躍協作任務（僅列未結案工單）
| 任務卡 | 所屬模組 | 狀態 | 更新日期 |
|---|---|---|---|
| [[※_SKILL/2026-10_data-scraper/60 協作任務/DEV-002-動態渲染管線\|DEV-002 動態渲染管線]] | 動態擷取 | 進行中 | 2026-10-15 |

## 3. 導航
- 技能入口說明：`docs/PROJECT.md`
- 產品規格：[[※_SKILL/2026-10_data-scraper/50 專案文件/SPEC-產品規格|產品規格]]
- 變更紀錄：[[※_SKILL/2026-10_data-scraper/50 專案文件/CHANGELOG|變更紀錄]]
- 資安態勢總覽：[[※_SKILL/2026-10_data-scraper/70 資安審查/SEC-000-資安審查總覽|SEC-000 資安審查總覽]]（工具版本、掃描歷程、弱點詳情與證據集中收納於此與個別 SEC 報告）
```
