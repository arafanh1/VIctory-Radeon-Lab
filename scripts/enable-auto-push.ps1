# Enables the repository asset-policy check and push-after-commit hook.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
& git -C $root rev-parse --git-dir | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'This folder is not a Git repository.' }
& git -C $root config --local core.hooksPath .githooks
if ($LASTEXITCODE -ne 0) { throw 'Could not configure Git hooks.' }
Write-Host 'Enabled asset-policy check and automatic push after each successful commit.'
Write-Host 'An upstream branch and GitHub authentication are required. Uncommitted edits are not pushed.'
