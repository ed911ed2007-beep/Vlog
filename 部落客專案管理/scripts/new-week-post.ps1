param(
    [string]$ProjectRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path,
    [datetime]$PublishDate = (Get-Date).Date.AddDays((5 - [int](Get-Date).DayOfWeek + 7) % 7)
)

$ErrorActionPreference = "Stop"

function Get-MatchPath {
    param(
        [string]$BasePath,
        [string]$Filter,
        [switch]$Directory
    )

    $item = Get-ChildItem -Path $BasePath -Filter $Filter |
        Where-Object { if ($Directory) { $_.PSIsContainer } else { -not $_.PSIsContainer } } |
        Select-Object -First 1

    if (-not $item) {
        throw "Path match not found: $Filter"
    }

    return $item.FullName
}

try {
    $calendarDir = Get-MatchPath -BasePath $ProjectRoot -Filter "01_*" -Directory
    $workflowDir = Get-MatchPath -BasePath $ProjectRoot -Filter "02_*" -Directory
    $draftDir = Get-ChildItem -Path $workflowDir -Directory | Select-Object -First 1 -ExpandProperty FullName
    $calendarPath = Get-MatchPath -BasePath $calendarDir -Filter "*.csv"

    if (-not $draftDir) {
        throw "Draft directory not found under workflow directory."
    }

    New-Item -ItemType Directory -Path $draftDir -Force | Out-Null

    $weekLabel = $PublishDate.ToString("yyyy-MM-dd")
    $filePath = Join-Path $draftDir ("post_{0}.md" -f $weekLabel)

    if (Test-Path $filePath) {
        Write-Output "Draft already exists: $filePath"
        exit 0
    }

    $calendarItem = Import-Csv -Path $calendarPath |
        Where-Object { $_.publish_date -eq $weekLabel } |
        Select-Object -First 1

    $title = ""
    $keyword = ""
    $cta = ""
    $reader = ""
    $outline = @(
        "Problem and context",
        "Key points and steps",
        "Practical takeaway and CTA"
    )

    if ($calendarItem) {
        $title = $calendarItem.title
        $keyword = $calendarItem.keyword
        $cta = $calendarItem.cta
        $reader = "Readers who want a clear weekly draft starting point"
        $outline = @(
            "Core context and common question for $title",
            "Main angle: $($calendarItem.angle)",
            "Practical reminder and CTA"
        )
    }

    $template = @"
# Weekly Draft

- Created: $weekLabel
- Publish Date: $weekLabel
- Topic: $title
- Target Reader: $reader
- Core Keyword: $keyword

## Outline
1. $($outline[0])
2. $($outline[1])
3. $($outline[2])

## Body

## CTA
$cta

## Social Copy
"@

    $template | Set-Content -Path $filePath -Encoding UTF8
    Write-Output "Created: $filePath"
}
catch {
    Write-Error "Failed to create weekly draft. $($_.Exception.Message)"
    exit 1
}
