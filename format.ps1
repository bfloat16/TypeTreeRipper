[CmdletBinding()]
param(
    [switch]$Check,
    [string]$ClangFormat = 'clang-format'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$formatter = Get-Command -Name $ClangFormat -CommandType Application -ErrorAction Stop
$extensions = '.c', '.cc', '.cpp', '.cxx', '.h', '.hh', '.hpp', '.hxx'
$files = Get-ChildItem -LiteralPath (Join-Path $PSScriptRoot 'source') -File -Recurse |
    Where-Object { $_.Extension -in $extensions } |
    Sort-Object -Property FullName

$formatArguments = @('--style=file')
if ($Check) {
    $formatArguments += '--dry-run', '--Werror'
} else {
    $formatArguments += '-i'
}

$failed = $false
foreach ($file in $files) {
    & $formatter.Source @formatArguments $file.FullName
    if ($LASTEXITCODE -ne 0) {
        $failed = $true
        Write-Warning "clang-format failed: $($file.FullName)"
    }
}

if ($failed) {
    throw 'Formatting failed. Review the clang-format diagnostics above.'
}

$action = if ($Check) { 'Checked' } else { 'Formatted' }
Write-Host "$action $($files.Count) C/C++ files in source."
