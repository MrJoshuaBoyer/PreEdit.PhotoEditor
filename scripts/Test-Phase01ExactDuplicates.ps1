# Phase 01 / Task 01-09: exact-duplicate identification feasibility test.
# Run with Windows PowerShell 5.1 or PowerShell 7, from any directory.
# Uses only built-in PowerShell capabilities; does not modify source images.
[CmdletBinding()]
param(
    [string] $DatasetDirectory
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot

if ([string]::IsNullOrWhiteSpace($DatasetDirectory)) {
    $generator = Join-Path $PSScriptRoot 'New-Phase00TestDataset.ps1'
    # The generator prints a verified local dataset path and does not edit originals.
    $output = & powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File $generator
    if ($LASTEXITCODE -ne 0) {
        throw 'Synthetic JPEG fixture generation failed.'
    }
    $lastLine = @($output)[-1]
    if ($lastLine -notmatch '^Verified three JPEG fixtures in (.+)$') {
        throw "Unexpected fixture generator output: $lastLine"
    }
    $DatasetDirectory = $Matches[1]
}

$dataset = (Resolve-Path -LiteralPath $DatasetDirectory -ErrorAction Stop).ProviderPath
$filenames = @('pattern.jpg', 'pattern-copy.jpg', 'alternate.jpg')
$paths = @{}
$before = @{}
foreach ($name in $filenames) {
    $path = Join-Path $dataset $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Required test fixture missing: $name"
    }
    $paths[$name] = $path
    $before[$name] = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
}

# This is a first proof of concept, not a production duplicate-search engine.
# Compare actual file bytes as well as hashes so the result is an exact match,
# rather than relying on hash equality alone.
function Test-ExactFileMatch {
    param([string] $First, [string] $Second)
    $a = [System.IO.File]::OpenRead($First)
    try {
        $b = [System.IO.File]::OpenRead($Second)
        try {
            if ($a.Length -ne $b.Length) { return $false }
            $bufferA = New-Object byte[] 8192
            $bufferB = New-Object byte[] 8192
            while ($true) {
                $countA = $a.Read($bufferA, 0, $bufferA.Length)
                $countB = $b.Read($bufferB, 0, $bufferB.Length)
                if ($countA -ne $countB) { return $false }
                if ($countA -eq 0) { return $true }
                for ($i = 0; $i -lt $countA; $i++) {
                    if ($bufferA[$i] -ne $bufferB[$i]) { return $false }
                }
            }
        } finally { $b.Dispose() }
    } finally { $a.Dispose() }
}

$exact = ($before['pattern.jpg'] -eq $before['pattern-copy.jpg']) -and
         (Test-ExactFileMatch $paths['pattern.jpg'] $paths['pattern-copy.jpg'])
$distinctA = ($before['pattern.jpg'] -ne $before['alternate.jpg']) -and
             -not (Test-ExactFileMatch $paths['pattern.jpg'] $paths['alternate.jpg'])
$distinctB = ($before['pattern-copy.jpg'] -ne $before['alternate.jpg']) -and
             -not (Test-ExactFileMatch $paths['pattern-copy.jpg'] $paths['alternate.jpg'])

# Recheck file contents to ensure the test did not modify any fixture.
$unchanged = $true
foreach ($name in $filenames) {
    if ((Get-FileHash -LiteralPath $paths[$name] -Algorithm SHA256).Hash -ne $before[$name]) {
        $unchanged = $false
    }
}

$checks = @(
    @{ Name = 'Exact JPEG copy identified'; Pass = $exact }
    @{ Name = 'Distinct image not marked duplicate (original)'; Pass = $distinctA }
    @{ Name = 'Distinct image not marked duplicate (copy)'; Pass = $distinctB }
    @{ Name = 'All input file bytes unchanged'; Pass = $unchanged }
)

Write-Host "Dataset: $dataset"
foreach ($check in $checks) {
    $status = if ($check.Pass) { 'PASS' } else { 'FAIL' }
    Write-Host "$status - $($check.Name)"
}

if (@($checks | Where-Object { -not $_.Pass }).Count -gt 0) {
    throw 'Phase 01 task 01-09 exact-duplicate feasibility test failed.'
}
Write-Host 'PASS - 1 exact duplicate pair and 1 distinct image; no source modification.'
