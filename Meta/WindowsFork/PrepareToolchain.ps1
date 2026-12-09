# SPDX-License-Identifier: BSD-2-Clause
# Prepare a compiler compatible with the Visual Studio STL on hosted Windows runners.
$ErrorActionPreference = 'Stop'
$minimumMajor = 22
$upgradeVersion = '22.1.8'

function Get-ClangMajor {
    param([string]$Compiler)
    $version = & $Compiler --version 2>&1 | Out-String
    if ($LASTEXITCODE -ne 0 -or $version -notmatch 'clang version (\d+)') {
        throw "Cannot identify Clang version: $version"
    }
    return [int]$Matches[1]
}

$existing = Get-Command clang-cl.exe -ErrorAction SilentlyContinue
if (-not $existing -or (Get-ClangMajor $existing.Source) -lt $minimumMajor) {
    choco upgrade llvm --version=$upgradeVersion --yes --no-progress
    if ($LASTEXITCODE -ne 0) { throw "LLVM installation failed: $LASTEXITCODE" }
    $llvmBin = Join-Path $env:ProgramFiles 'LLVM\bin'
} else {
    $llvmBin = Split-Path -Parent $existing.Source
}
$env:PATH = "$llvmBin;$env:PATH"
$compiler = (Get-Command clang-cl.exe -ErrorAction Stop).Source
if ((Get-ClangMajor $compiler) -lt $minimumMajor) {
    throw "Expected Clang $minimumMajor or newer: $compiler"
}
Write-Host "Selected compiler: $compiler"
& $compiler --version
if ($LASTEXITCODE -ne 0) { throw 'Clang version probe failed' }
if ($env:GITHUB_PATH) {
    Add-Content -LiteralPath $env:GITHUB_PATH -Value $llvmBin -Encoding utf8
}
