#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Initialize a new LLM Wiki project from the starter template.

.DESCRIPTION
    Copies templates/llmwiki-starter/ into the destination directory.
    The destination must not exist, or must be empty.

.PARAMETER Destination
    Path where the new wiki project will be created.

.EXAMPLE
    .\scripts\init_llmwiki.ps1 -Destination "$env:USERPROFILE\my-llmwiki"

.EXAMPLE
    pwsh ./scripts/init_llmwiki.ps1 ~/my-llmwiki
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Destination
)

$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$RootDir   = (Resolve-Path (Join-Path $ScriptDir "..")).Path
$Src       = Join-Path $RootDir (Join-Path "templates" "llmwiki-starter")

if (-not (Test-Path -LiteralPath $Src)) {
    Write-Error "starter template not found: $Src"
    exit 1
}

if (Test-Path -LiteralPath $Destination) {
    $existing = Get-ChildItem -LiteralPath $Destination -Force -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($null -ne $existing) {
        Write-Error "destination exists and is not empty: $Destination"
        exit 1
    }
}
else {
    New-Item -ItemType Directory -Force -Path $Destination | Out-Null
}

Get-ChildItem -LiteralPath $Src -Force |
    Copy-Item -Destination $Destination -Recurse -Force

Write-Host "Initialized LLM Wiki starter at: $Destination"
Write-Host "Next steps:"
Write-Host "1. Put source files under raw/books, raw/articles, or raw/notes"
Write-Host "2. Configure your agent to read CLAUDE.md or copy its content into the agent's project rules file"
Write-Host "3. Run your extraction workflow"
Write-Host "4. Start recon, then ingest chapter by chapter"
