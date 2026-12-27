<#
.SYNOPSIS
    Verify obsidian-docs skill integrity and encoding standard.
#>

[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$skillRoot = Split-Path -Parent $scriptDir

Write-Host "=== Validating obsidian-docs skill ===" -ForegroundColor Cyan
Write-Host "Skill root: $skillRoot"

$errors = [System.Collections.Generic.List[string]]::new()

# 1. Check SKILL.md
$skillMdPath = Join-Path $skillRoot "SKILL.md"
if (-not (Test-Path $skillMdPath)) {
    $errors.Add("Missing core file: SKILL.md")
} else {
    $content = [System.IO.File]::ReadAllText($skillMdPath, [System.Text.Encoding]::UTF8)
    if (-not ($content -match "(?s)^---\r?\nname:\s*obsidian-docs\r?\ndescription:.*?---")) {
        $errors.Add("SKILL.md frontmatter is invalid or missing required fields")
    }
}

# 2. Check references
$expectedRefs = @(
    "taxonomy-guide.md",
    "frontmatter-spec.md",
    "mcp-troubleshooting.md",
    "examples.md",
    "external-skill-interop.md"
)
foreach ($ref in $expectedRefs) {
    $refPath = Join-Path $skillRoot "references\$ref"
    if (-not (Test-Path $refPath)) {
        $errors.Add("Missing reference: references\$ref")
    }
}

# 3. Check resources/templates
$templateDir = Join-Path $skillRoot "resources\templates"
if (-not (Test-Path $templateDir)) {
    $errors.Add("Missing directory: resources\templates")
} else {
    $existingTemplates = Get-ChildItem -Path $templateDir -Filter "*.md"
    if ($existingTemplates.Count -lt 10) {
        $errors.Add("Expected at least 10 template files in resources\templates, found $($existingTemplates.Count)")
    }
}

# 4. Check for UTF-8 BOM
$mdFiles = Get-ChildItem -Path $skillRoot -Recurse -Filter "*.md"
foreach ($file in $mdFiles) {
    $bytes = [System.IO.File]::ReadAllBytes($file.FullName)
    if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) {
        $errors.Add("File has UTF-8 BOM (Rule 6 violation): $($file.FullName)")
    }
}

# 5. Check collaboration and template boundaries
$taskTemplate = [System.IO.File]::ReadAllText((Join-Path $templateDir "協作任務.md"))
$mapTemplate = [System.IO.File]::ReadAllText((Join-Path $templateDir "專案地圖.md"))
$generalTemplate = [System.IO.File]::ReadAllText((Join-Path $templateDir "通用文件.md"))
if ($taskTemplate -match '(?m)^狀態維護者:\s*"Antigravity"') {
    $errors.Add("Collaboration task template must not hard-code Antigravity as status writer")
}
if ($taskTemplate -notmatch '待審閱' -or $taskTemplate -notmatch '驗收交接') {
    $errors.Add("Collaboration task template must support review handoff")
}
if ($mapTemplate -match '```dataview' -or
    $mapTemplate -notmatch '## 4\. 活躍協作任務' -or
    $mapTemplate -match '### 進行中任務') {
    $errors.Add("Project Map must be zero-plugin Markdown with static active-task table and no Dataview block")
}
foreach ($v215Tmpl in @("系統架構.md", "共用契約.md", "介面契約.md", "待辦清單.md")) {
    if (-not (Test-Path (Join-Path $templateDir $v215Tmpl))) {
        $errors.Add("Missing core template: resources\templates\$v215Tmpl")
    }
}
$archTemplate = [System.IO.File]::ReadAllText((Join-Path $templateDir "系統架構.md"), [System.Text.Encoding]::UTF8)
if ($archTemplate -notmatch '自動化守門') {
    $errors.Add("System architecture template must include automated guardrail column (自動化守門)")
}
$uiTemplatePath = Join-Path $templateDir "介面契約.md"
if (Test-Path $uiTemplatePath) {
    $uiTemplate = [System.IO.File]::ReadAllText($uiTemplatePath, [System.Text.Encoding]::UTF8)
    if ($uiTemplate -notmatch '(?m)^類型:\s*介面契約' -or
        $uiTemplate -notmatch '全站共用 UI 元件唯一入口註冊表' -or
        $uiTemplate -notmatch '自動化守門') {
        $errors.Add("UI contract template must contain 類型: 介面契約, shared UI registry, and automated guardrail mapping")
    }
}
if ($taskTemplate -notmatch 'UI-共用介面與互動契約' -or $taskTemplate -notmatch '跨模組一致性檢核') {
    $errors.Add("Collaboration task template must reference optional UI contract and cross-module consistency checklist")
}
if ($mapTemplate -notmatch '(?s)^---\r?\n.*?\r?\n---\r?\n> \[!FOCUS\]') {
    $errors.Add("Project Map focus pointer must immediately follow frontmatter")
}
if ($generalTemplate -notmatch '(?m)^對應版本:' -or $generalTemplate -notmatch '(?m)^關聯PR:') {
    $errors.Add("Technical document template must support code-version evidence")
}
$extArtifactPath = Join-Path $templateDir "外部成果.md"
if (-not (Test-Path $extArtifactPath)) {
    $errors.Add("Missing external skill artifact template: resources\templates\外部成果.md")
} else {
    $extArtifactTemplate = [System.IO.File]::ReadAllText($extArtifactPath, [System.Text.Encoding]::UTF8)
    if ($extArtifactTemplate -notmatch '(?m)^類型:\s*外部成果' -or
        $extArtifactTemplate -notmatch '(?m)^來源Skill:' -or
        $extArtifactTemplate -notmatch '(?m)^權威來源:' -or
        $extArtifactTemplate -notmatch '(?m)^關聯識別碼:') {
        $errors.Add("External artifact template must contain 類型: 外部成果, 來源Skill, 權威來源, and 關聯識別碼")
    }
}

# 6. Check SKILL.md and examples.md rules alignment
$examplesPath = Join-Path $skillRoot "references\examples.md"
if (Test-Path $examplesPath) {
    $examplesContent = [System.IO.File]::ReadAllText($examplesPath, [System.Text.Encoding]::UTF8)
    if ($examplesContent -match '### 進行中任務') {
        $errors.Add("references/examples.md must not contain stale manual roadmap board (### 進行中任務)")
    }
    if ($examplesContent -match '\[\[docs/PROJECT') {
        $errors.Add("references/examples.md must not use Vault wiki-links for repo files outside the vault")
    }
    if ($examplesContent -match '(?m)^狀態:\s*已審閱' -or $examplesContent -match '(?m)^狀態:\s*已定案') {
        $errors.Add("references/examples.md must not contain non-spec status (已審閱 / 已定案)")
    }
}
if ($content -match '檢視「專案進度與待辦看板') {
    $errors.Add("SKILL.md must not reference stale manual roadmap board instructions")
}
if ($content -match '(?m)^- `狀態`：`草稿`、`使用中`、`進行中`、`已定案`') {
    $errors.Add("SKILL.md must partition document and task status per frontmatter-spec.md")
}

# 7. Check templates default status against frontmatter-spec
$allowedDocStatuses = @("草稿", "提案中", "已驗證", "使用中", "已取代", "已廢棄")
$allowedTaskStatuses = @("待辦", "規劃中", "進行中", "待審閱", "受阻", "完成")
foreach ($tmpl in $existingTemplates) {
    $tmplContent = [System.IO.File]::ReadAllText($tmpl.FullName, [System.Text.Encoding]::UTF8)
    if ($tmplContent -match '(?m)^狀態:\s*([^\r\n]+)') {
        $statusVal = $matches[1].Trim().Trim('"').Trim("'")
        $isTask = ($tmpl.Name -eq "協作任務.md")
        $valid = if ($isTask) { $allowedTaskStatuses -contains $statusVal } else { $allowedDocStatuses -contains $statusVal }
        if (-not $valid) {
            $errors.Add("Template $($tmpl.Name) has invalid status '$statusVal' per frontmatter-spec.md")
        }
        if (-not $isTask -and $statusVal -eq "已驗證") {
            $errors.Add("Template $($tmpl.Name) must not default to '已驗證' without evidence")
        }
    }
}

# 8. Check Markdown table wiki-links use escaped pipes (\|) and consistent column counts
$tableCheckFiles = @()
$tableCheckFiles += Get-Item $skillMdPath
$tableCheckFiles += Get-ChildItem -Path (Join-Path $skillRoot "references") -Filter "*.md"
$tableCheckFiles += Get-ChildItem -Path $templateDir -Filter "*.md"
$examplesDir = Join-Path $skillRoot "references\examples"
if (Test-Path $examplesDir) {
    $tableCheckFiles += Get-ChildItem -Path $examplesDir -Filter "*.md"
}
foreach ($f in $tableCheckFiles) {
    $lines = [System.IO.File]::ReadAllLines($f.FullName, [System.Text.Encoding]::UTF8)
    $expectedCols = $null
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $line = $lines[$i]
        if ($line -match '^\|.*\|$' -and $line -notmatch '^\|\s*$') {
            if ($line -match '\[\[[^\]\\]+\|') {
                $errors.Add("Unescaped wiki-link pipe inside Markdown table at $($f.Name):$($i + 1) (use [[path\|alias]])")
            }
            $unescapedPipes = ([regex]::Matches($line, '(?<!\\)\|')).Count
            if ($null -eq $expectedCols) {
                $expectedCols = $unescapedPipes
            } elseif ($unescapedPipes -ne $expectedCols) {
                $errors.Add("Markdown table column mismatch at $($f.Name):$($i + 1) (expected $expectedCols pipes, got $unescapedPipes)")
            }
        } else {
            $expectedCols = $null
        }
    }
}

# 9. Output results
if ($errors.Count -eq 0) {
    Write-Host "[SUCCESS] All verification checks passed!" -ForegroundColor Green
    exit 0
} else {
    Write-Host "[FAILED] Found $($errors.Count) error(s):" -ForegroundColor Red
    foreach ($err in $errors) {
        Write-Host "  - $err" -ForegroundColor Yellow
    }
    exit 1
}
