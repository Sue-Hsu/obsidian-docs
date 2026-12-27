# obsidian-docs

自己使用的跨AI Agent共用的Obsidian 知識庫文件治理技能庫。

---

## 零外掛與冷熱分層讀取架構

本技能採用 100% 純 Markdown 設計，不依賴任何 Obsidian 社群外掛，同時兼顧人類瀏覽直覺與 AI Agent 低 Token 精準讀取：
- 冷熱三層分流（Hot / Warm / Cold）：將專案筆記明確區分為熱區（`MAP`、`00 系統總覽/`、目標模組 `SPEC`、活躍 `COLLAB`）、溫區（`BACKLOG`、`CHANGELOG`、`SEC-000`）與冷區（歷史訪談、審查報告、`已結案/` 工單），開發時預設只載入熱區。
- 靜態索引與局部讀取：專案地圖改採頂部 5 行 `> [!FOCUS]`、業務模組索引表與精簡活躍工單靜態表；搭配 Obsidian 原生 MCP 工具（`get_vault_tree`、`get_note_properties`、`get_note_outline` ＋ `get_vault_file_partial`）精準存取，避免全庫掃描與上下文膨脹。

---

## 倉庫內容架構

```text
obsidian-docs/
├── SKILL.md                          # 技能主規則（含情境選型決策矩陣）
├── README.md                         # 本維護手冊
├── references/                       # 規範指南與按需讀取範例
│   ├── taxonomy-guide.md             # 目錄命名與生命週期指南
│   ├── frontmatter-spec.md           # YAML 屬性與狀態枚舉規範
│   ├── mcp-troubleshooting.md        # 各 Client MCP 設定與 401 排錯
│   ├── examples.md                   # 範例路由索引
│   └── examples/                     # 拆分後的模組化範例（節省 Token）
│       ├── project-core.md           # 專案地圖與產品規格範例
│       ├── security.md               # 資安總覽 (SEC-000) 與工具報告範例
│       ├── release.md                # 中大型架構與發布手冊範例
│       └── external-eval.md          # 外部工具評估報告範例
├── resources/
│   └── templates/                    # 17 份標準 Markdown 範本庫
│       ├── 專案地圖.md
│       ├── 系統架構.md
│       ├── 共用契約.md
│       ├── 介面契約.md
│       ├── 產品規格.md
│       ├── 協作任務.md
│       ├── 待辦清單.md
│       ├── 需求訪談.md
│       ├── 研究筆記.md
│       ├── 變更紀錄.md
│       ├── 通用文件.md
│       ├── 跨專案決策.md
│       ├── AI 提案.md
│       ├── 外部成果.md
│       ├── 外部評估.md
│       ├── 資安審查.md
│       └── 資安總覽.md
└── scripts/                          # 維護腳本
    ├── test-skill.ps1                # 格式驗證
    └── install-global.ps1            # Antigravity 全域安裝
```

---

## 常用情境與範本速查

| 情境 | 目標目錄 | 使用範本 | 參考範例 |
|---|---|---|---|
| 專案開局、建立導航地圖 | `10 專案地圖/` | `專案地圖.md` | `project-core.md` #範例一 |
| 需求訪談、候選選項記錄 | `15 需求訪談/` | `需求訪談.md` | `project-core.md` #範例二引用 |
| 撰寫系統產品規格書 | `50 專案文件/` | `產品規格.md` | `project-core.md` #範例二 |
| 開發工單與具體任務卡 | `60 協作任務/` | `協作任務.md` | `project-core.md` #範例一引用 |
| 資安態勢總覽頁 | `70 資安審查/` | `資安總覽.md` | `security.md` #範例一 |
| 工具掃描或弱點複測報告 | `70 資安審查/` | `資安審查.md` | `security.md` #範例二 |
| 對外公開交付的使用手冊 | `50 專案文件/05 對外發布/` | `通用文件.md` | `release.md` #範例二 |
| 外部工具與 Chrome 插件評估 | `※_外部評估/` | `外部評估.md` | `external-eval.md` #範例一 |
