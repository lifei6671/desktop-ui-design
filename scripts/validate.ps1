$ErrorActionPreference = 'Stop'
$scriptDir = $PSScriptRoot
if ($scriptDir.StartsWith('\\?\UNC\')) { $scriptDir = '\\' + $scriptDir.Substring(8) }
elseif ($scriptDir.StartsWith('\\?\')) { $scriptDir = $scriptDir.Substring(4) }
$root = [System.IO.Path]::GetDirectoryName($scriptDir)
$required = @('SKILL.md','README.md','LICENSE','references/visual-design.md','references/neutral-glass.md','references/motion-design.md','references/content-design.md','assets/neutral-glass-tokens.css','references/interaction-design.md','references/component-patterns.md','references/accessibility.md','references/acceptance-criteria.md','assets/design-tokens.css','assets/components.css','assets/component-gallery.html')
foreach ($path in $required) {
    if (-not (Test-Path -LiteralPath (Join-Path $root $path) -PathType Leaf)) { throw "Missing: $path" }
}
$skill = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $root 'SKILL.md')
if ($skill -notmatch '\A---\r?\n(?<meta>[\s\S]*?)\r?\n---(?:\r?\n|$)') { throw 'Missing YAML frontmatter' }
$meta = $Matches.meta
if ($meta -notmatch '(?m)^name: ([a-z0-9]+(?:-[a-z0-9]+)*)\r?$') { throw 'Invalid skill name' }
$name = $Matches[1]
if ($name.Length -gt 64 -or $name -ne (Split-Path -Leaf $root)) { throw 'Name must match directory and be <=64 chars' }
if ($meta -notmatch '(?m)^description: (.+)\r?$') { throw 'Missing description' }
if ($Matches[1].Trim().Length -gt 1024) { throw 'Description exceeds 1024 chars' }
if (($skill -split '\r?\n').Count -gt 500) { throw 'SKILL.md exceeds 500 lines' }
foreach ($match in [regex]::Matches($skill,'\]\(((?:references|assets)/[^)]+)\)')) {
    if (-not (Test-Path -LiteralPath (Join-Path $root $match.Groups[1].Value) -PathType Leaf)) { throw "Broken reference: $($match.Groups[1].Value)" }
}
$tokens = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $root 'assets/design-tokens.css')
$css = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $root 'assets/components.css')
$html = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $root 'assets/component-gallery.html')
$glass = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $root 'assets/neutral-glass-tokens.css')
$defined = @([regex]::Matches(($tokens + $glass),'(--ui-[a-z0-9-]+)\s*:') | ForEach-Object { $_.Groups[1].Value })
foreach ($match in [regex]::Matches(($tokens + $glass + $css + $html),'var\((--ui-[a-z0-9-]+)')) {
    if ($defined -notcontains $match.Groups[1].Value) { throw "Undefined token: $($match.Groups[1].Value)" }
}
foreach ($match in [regex]::Matches($html,'href="([^"]+\.css)"')) {
    if (-not (Test-Path -LiteralPath (Join-Path (Join-Path $root 'assets') $match.Groups[1].Value) -PathType Leaf)) { throw "Missing stylesheet: $($match.Groups[1].Value)" }
}
Write-Output "PASS: skill structure, metadata, references and CSS token usage."
