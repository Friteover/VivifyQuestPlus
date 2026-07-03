param(
    [switch]$clean,
    [string]$ndk
)

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$root = Split-Path -Parent $scriptDir
Set-Location $root

$buildDir = Join-Path $root "build"

if ($clean) {
    if (Test-Path $buildDir) {
        Remove-Item -Recurse -Force $buildDir
    }
    Write-Host "Cleaned build directory: $buildDir"
    exit 0
}

if (-not $ndk) {
    $ndk = $env:ANDROID_NDK_HOME
}
if (-not $ndk) {
    $ndk = $env:CMAKE_ANDROID_NDK
}
if ($ndk) {
    Write-Host "Using Android NDK path: $ndk"
}

$cmakePath = $null
$cmakeCommand = Get-Command cmake -ErrorAction SilentlyContinue
if ($cmakeCommand) {
    $cmakePath = $cmakeCommand.Path
} else {
    $possiblePaths = @(
        "$env:ProgramFiles\CMake\bin\cmake.exe",
        "$env:ProgramFiles(x86)\CMake\bin\cmake.exe",
        "$env:LocalAppData\Programs\CMake\bin\cmake.exe"
    )
    foreach ($path in $possiblePaths) {
        if (Test-Path $path) {
            $cmakePath = $path
            break
        }
    }
}

if (-not $cmakePath) {
    Write-Error "CMake is required but was not found on PATH or in standard installation locations."
    exit 1
}

if (-not $ndk -or -not (Test-Path $ndk)) {
    Write-Error "Android NDK path is required to build the Quest mod. Set ANDROID_NDK_HOME or CMAKE_ANDROID_NDK, or pass -ndk <path> to this script."
    exit 1
}

if (-not (Test-Path $buildDir)) {
    New-Item -ItemType Directory -Path $buildDir | Out-Null
}

$cmakeArgs = @(
    "-S", $root,
    "-B", $buildDir,
    "-DCMAKE_BUILD_TYPE=Release",
    "-DCMAKE_LIBRARY_OUTPUT_DIRECTORY=$buildDir",
    "-DCMAKE_ARCHIVE_OUTPUT_DIRECTORY=$buildDir",
    "-DCMAKE_RUNTIME_OUTPUT_DIRECTORY=$buildDir",
    "-DCMAKE_ANDROID_NDK=$ndk"
)

Write-Host "Configuring project..."
& "$cmakePath" @cmakeArgs
if ($LASTEXITCODE -ne 0) {
    Write-Error "CMake configuration failed."
    exit $LASTEXITCODE
}

Write-Host "Building project..."
& "$cmakePath" --build $buildDir --config Release
if ($LASTEXITCODE -ne 0) {
    Write-Error "Build failed."
    exit $LASTEXITCODE
}

Write-Host "Build completed successfully."
exit 0
