# Run on Windows with Windows PowerShell 5.1.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

$repoRoot = Split-Path -Parent $PSScriptRoot
$datasetRoot = Join-Path $repoRoot '.local/test-data'
$dataset = Join-Path $datasetRoot ("phase-00-" + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $dataset -Force | Out-Null

function Write-SyntheticJpeg {
    param(
        [string] $Path,
        [System.Drawing.Color] $Background,
        [System.Drawing.Brush] $Foreground
    )

    $bitmap = [System.Drawing.Bitmap]::new(160, 120)
    try {
        $graphics = [System.Drawing.Graphics]::FromImage($bitmap)
        try {
            $graphics.Clear($Background)
            $graphics.FillRectangle($Foreground, 20, 20, 55, 75)
            $graphics.FillEllipse($Foreground, 95, 40, 45, 45)
        } finally {
            $graphics.Dispose()
        }
        $bitmap.Save($Path, [System.Drawing.Imaging.ImageFormat]::Jpeg)
    } finally {
        $bitmap.Dispose()
    }
}

$pattern = Join-Path $dataset 'pattern.jpg'
$duplicate = Join-Path $dataset 'pattern-copy.jpg'
$alternate = Join-Path $dataset 'alternate.jpg'
Write-SyntheticJpeg -Path $pattern -Background White -Foreground ([System.Drawing.Brushes]::Navy)
Copy-Item -LiteralPath $pattern -Destination $duplicate
Write-SyntheticJpeg -Path $alternate -Background Black -Foreground ([System.Drawing.Brushes]::Orange)

foreach ($file in @($pattern, $duplicate, $alternate)) {
    $decoded = [System.Drawing.Image]::FromFile($file)
    try {
        if ($decoded.Width -ne 160 -or $decoded.Height -ne 120) {
            throw "Unexpected image dimensions in $file"
        }
    } finally {
        $decoded.Dispose()
    }
}

$patternHash = (Get-FileHash -LiteralPath $pattern).Hash
if ($patternHash -ne (Get-FileHash -LiteralPath $duplicate).Hash) {
    throw 'The duplicate does not match the original fixture.'
}
if ($patternHash -eq (Get-FileHash -LiteralPath $alternate).Hash) {
    throw 'The alternate unexpectedly matches the original fixture.'
}

Write-Output "Verified three JPEG fixtures in $dataset"
