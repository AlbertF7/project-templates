# scripts/new.ps1 -- Scaffold a new project from a template.
#
# Usage:
#   .\scripts\new.ps1 <template> <destination> [-Git]
#
# Arguments:
#   Template     Path relative to templates\ (e.g. api-service\node-fastify-minimal)
#   Destination  Directory to create for the new project
#
# Options:
#   -Git         Run git init and create an initial commit in the destination

[CmdletBinding()]
param (
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Template,

    [Parameter(Mandatory = $true, Position = 1)]
    [string]$Destination,

    [switch]$Git
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------------------------------------------------------------------------
# Resolve repo root (script lives in <root>\scripts\)
# ---------------------------------------------------------------------------

$ScriptDir   = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot    = Split-Path -Parent $ScriptDir
$TemplatesDir = Join-Path $RepoRoot 'templates'
$TemplateDir  = Join-Path $TemplatesDir $Template

# ---------------------------------------------------------------------------
# Validate template exists
# ---------------------------------------------------------------------------

if (-not (Test-Path $TemplateDir -PathType Container)) {
    Write-Error "Template not found: templates\$Template"

    $available = Get-ChildItem -Path $TemplatesDir -Recurse -Depth 1 -Directory -ErrorAction SilentlyContinue |
        Where-Object { $_.Parent.Parent.Name -eq (Split-Path $TemplatesDir -Leaf) -or
                       $_.FullName -replace [regex]::Escape($TemplatesDir + '\'), '' -match '^[^\\]+\\[^\\]+$' } |
        ForEach-Object { $_.FullName -replace [regex]::Escape($TemplatesDir + '\'), '' } |
        Sort-Object

    if ($available) {
        Write-Host ""
        Write-Host "Available templates:"
        $available | ForEach-Object { Write-Host "  $_" }
    } else {
        Write-Host "No templates found. See ROADMAP.md -- templates are added in Phase 6."
    }
    exit 1
}

# ---------------------------------------------------------------------------
# Refuse to overwrite existing destination
# ---------------------------------------------------------------------------

if (Test-Path $Destination) {
    Write-Error "Destination already exists: $Destination`nChoose a different path or remove it first."
    exit 1
}

# ---------------------------------------------------------------------------
# Collect placeholder values interactively
# ---------------------------------------------------------------------------

Write-Host ""
Write-Host "Scaffolding: templates\$Template  ->  $Destination"
Write-Host ""

$ProjectName = Read-Host "Project name  (PROJECT_NAME)  e.g. My Awesome App"
if ([string]::IsNullOrWhiteSpace($ProjectName)) {
    Write-Error "Project name is required."
    exit 1
}

# Derive a safe default PACKAGE_NAME from PROJECT_NAME
$DefaultPkg = $ProjectName.ToLower() -replace '[^a-z0-9]', '-' -replace '-{2,}', '-' -replace '^-|-$', ''

$PackageInput = Read-Host "Package name  (PACKAGE_NAME) [$DefaultPkg]"
$PackageName  = if ([string]::IsNullOrWhiteSpace($PackageInput)) { $DefaultPkg } else { $PackageInput }

$CurrentYear = (Get-Date).Year.ToString()
$YearInput   = Read-Host "Copyright year      (YEAR)    [$CurrentYear]"
$Year        = if ([string]::IsNullOrWhiteSpace($YearInput)) { $CurrentYear } else { $YearInput }

# ---------------------------------------------------------------------------
# Copy template
# ---------------------------------------------------------------------------

Write-Host ""
Write-Host "Copying template..."
Copy-Item -Path $TemplateDir -Destination $Destination -Recurse

# ---------------------------------------------------------------------------
# Replace placeholder tokens in all text files
# ---------------------------------------------------------------------------

Write-Host "Replacing placeholder tokens..."

Get-ChildItem -Path $Destination -Recurse -File | ForEach-Object {
    $file = $_.FullName

    # Skip binary files by checking for null bytes
    $bytes = [System.IO.File]::ReadAllBytes($file)
    if ($bytes -contains 0) { return }

    $content = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)
    $updated = $content `
        -replace 'PROJECT_NAME', $ProjectName `
        -replace 'PACKAGE_NAME', $PackageName `
        -replace 'YEAR',         $Year

    if ($updated -ne $content) {
        [System.IO.File]::WriteAllText($file, $updated, [System.Text.Encoding]::UTF8)
    }
}

# ---------------------------------------------------------------------------
# Optional: git init
# ---------------------------------------------------------------------------

if ($Git) {
    Write-Host "Initializing git repository..."
    git -C $Destination init -b main
    git -C $Destination add .
    git -C $Destination commit -m "Initial commit (scaffolded from template: $Template)"
}

# ---------------------------------------------------------------------------
# Done
# ---------------------------------------------------------------------------

Write-Host ""
Write-Host "Done! Project created at: $Destination"
Write-Host ""
Write-Host "Next steps:"
Write-Host "  cd $Destination"
Write-Host "  pnpm install"
Write-Host "  pnpm dev"
Write-Host ""
