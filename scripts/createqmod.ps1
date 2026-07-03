param(
    [string]$output = "Vivify.qmod"
)

try {
    Add-Type -AssemblyName System.IO.Compression.FileSystem -ErrorAction Stop
    Add-Type -AssemblyName System.IO.Compression -ErrorAction Stop
} catch {
    Write-Error "Failed to load compression assemblies. Cannot create qmod package."
    exit 1
}

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$root = Split-Path -Parent $scriptDir
Set-Location $root

$outputPath = Join-Path $root $output
if (Test-Path $outputPath) {
    Remove-Item -Force $outputPath
}

function Add-File($zip, $filePath, $entryName) {
    [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $filePath, $entryName, [System.IO.Compression.CompressionLevel]::Optimal) | Out-Null
}

function Add-Directory($zip, $directory, $basePath) {
    Get-ChildItem -Path $directory -Recurse -File | ForEach-Object {
        $relativePath = $_.FullName.Substring($basePath.Length).TrimStart('\', '/') -replace '\\', '/'
        Add-File $zip $_.FullName $relativePath
    }
}

if (-not (Test-Path "$root\mod.json")) {
    Write-Error "mod.json not found in repository root."
    exit 1
}

$zip = [IO.Compression.ZipFile]::Open($outputPath, [IO.Compression.ZipArchiveMode]::Create)
try {
    Add-File $zip "$root\mod.json" "mod.json"

    $buildDir = Join-Path $root "build"
    $libPath = Join-Path $buildDir "libvivify.so"
    if (Test-Path $libPath) {
        Add-File $zip $libPath "libvivify.so"
    } else {
        Write-Warning "Built library not found: $libPath. The qmod archive will not include the compiled mod unless the build is completed."
    }

    $coverPath = Join-Path $root "cover.png"
    if (Test-Path $coverPath) {
        Add-File $zip $coverPath "cover.png"
    }

    $libsDir = Join-Path $root "extern\libs"
    if (Test-Path $libsDir) {
        Add-Directory $zip $libsDir $root
    }
} finally {
    $zip.Dispose()
}

Write-Host "Created $outputPath"
exit 0
