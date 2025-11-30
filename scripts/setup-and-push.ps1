<#
PowerShell helper to initialize a local git repo and push to a remote.
Usage examples (run from project root):
  # Basic init and commit (you'll be prompted for name/email if not provided)
  pwsh -File .\scripts\setup-and-push.ps1 -Name "Your Name" -Email "you@example.com"

  # Init, create remote and push (provide remote URL)
  pwsh -File .\scripts\setup-and-push.ps1 -Name "Your Name" -Email "you@example.com" -RemoteUrl "https://github.com/yourname/yourrepo.git"

Notes:
- This script requires Git installed and available on PATH.
- To create a GitHub repo from the command line you can use `gh repo create` (GitHub CLI), or create the repo in the GitHub web UI and paste the remote URL here.
#>

param(
    [string]$Name,
    [string]$Email,
    [string]$RemoteUrl
)

function Abort($msg) {
    Write-Host "ERROR: $msg" -ForegroundColor Red
    exit 1
}

# Ensure script runs from project root when invoked from there
$cwd = Get-Location
Write-Host "Working directory: $cwd"

# Check git available
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Abort "Git is not installed or not on PATH. Install Git for Windows: https://git-scm.com/download/win or run 'winget install --id Git.Git -e --source winget'"
}

# Set local git config if provided
if ($Name) {
    git config --local user.name "$Name"
}
if ($Email) {
    git config --local user.email "$Email"
}

# Initialize repo if needed
$gitDir = Join-Path -Path $cwd -ChildPath ".git"
if (-not (Test-Path $gitDir)) {
    Write-Host "Initializing git repository..."
    git init || Abort "git init failed"
    git checkout -b main || Abort "creating branch 'main' failed"
} else {
    Write-Host ".git already exists — skipping git init"
}

# Add files and commit if no commits yet
$hasCommits = (git rev-parse --verify HEAD 2>$null) -ne $null
if (-not $hasCommits) {
    git add . || Abort "git add failed"
    git commit -m "Initial commit" || Abort "git commit failed (make sure user.name and user.email are set)"
} else {
    Write-Host "Repository already has commits — skipping initial commit"
}

# Add remote and push if provided
if ($RemoteUrl) {
    # If origin exists, update it
    $existing = git remote | Select-String -Pattern '^origin$' -Quiet
    if ($existing) {
        Write-Host "Updating existing 'origin' remote to $RemoteUrl"
        git remote set-url origin $RemoteUrl || Abort "failed to set remote URL"
    } else {
        Write-Host "Adding remote origin: $RemoteUrl"
        git remote add origin $RemoteUrl || Abort "failed to add remote"
    }

    Write-Host "Pushing to origin main..."
    git push -u origin main || Abort "git push failed — authenticate as needed and re-run the script"
    Write-Host "Push completed."
} else {
    Write-Host "No remote URL provided. To push, run these commands after creating a remote:"
    Write-Host "  git remote add origin https://github.com/<your-user>/<your-repo>.git"
    Write-Host "  git push -u origin main"
}

Write-Host "Done." -ForegroundColor Green
