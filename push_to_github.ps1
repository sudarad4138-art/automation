param(
    [string]$RepoUrl = "https://github.com/sudarad4138-art/automation.git",
    [string]$Branch = "main",
    [string]$CommitMessage = "Add tests and Jenkins pipeline",
    [string]$Files = "Jenkinsfile,requirements.txt,2_login_web.robot",
    [string]$UserName = "",
    [string]$UserEmail = "",
    [string]$PAT = ""
)

function Fail([string]$msg){ Write-Host $msg -ForegroundColor Red; exit 1 }

Write-Host "Running push_to_github.ps1" -ForegroundColor Cyan

if (-not (Get-Command git -ErrorAction SilentlyContinue)){
    Fail "git is not installed or not in PATH. Install Git and rerun the script."
}

# Ensure in repository root (script assumes CWD is project folder)
$cwd = Get-Location
Write-Host "Working directory: $cwd"

# Initialize repo if needed
if (-not (Test-Path .git)){
    git init || Fail "git init failed"
    Write-Host "Initialized empty git repository"
}

# Configure user if provided and not already set
if ($UserName -ne ""){
    git config user.name "$UserName"
}
if ($UserEmail -ne ""){
    git config user.email "$UserEmail"
}

# Add files
$filesArray = $Files -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' }
$added = $false
foreach ($f in $filesArray){
    if (Test-Path $f){
        git add -- "$f"; $added = $true
        Write-Host "Added: $f"
    } else {
        Write-Host "Warning: file not found, skipping: $f" -ForegroundColor Yellow
    }
}

if (-not $added){
    Write-Host "No files added. Nothing to commit." -ForegroundColor Yellow
} else {
    # Commit (allow empty message if nothing new)
    git commit -m "$CommitMessage" 2>$null
    if ($LASTEXITCODE -eq 0){
        Write-Host "Committed changes"
    } else {
        Write-Host "No changes to commit or commit failed." -ForegroundColor Yellow
    }
}

# Ensure branch name
git branch -M $Branch 2>$null

# Remote handling
$origRemoteUrl = $null
try{
    $origRemoteUrl = git remote get-url origin 2>$null
} catch { $origRemoteUrl = $null }

if (-not $origRemoteUrl){
    if ($PAT -and $UserName){
        # embed credentials temporarily
        $escapedUrl = $RepoUrl -replace 'https://',''
        $pushUrl = "https://$UserName:$PAT@{0}" -f $escapedUrl
        git remote add origin $pushUrl
        Write-Host "Added remote origin with embedded PAT (temporary)"
        $usedTempRemote = $true
    } else {
        git remote add origin $RepoUrl
        Write-Host "Added remote origin: $RepoUrl"
        $usedTempRemote = $false
    }
} else {
    Write-Host "Remote origin already set: $origRemoteUrl"
    $usedTempRemote = $false
}

# Push
Write-Host "Pushing to remote origin/$Branch..."
if ($PAT -and $UserName -and -not $origRemoteUrl){
    git push -u origin $Branch || Fail "Push failed"
} else {
    git push -u origin $Branch || Fail "Push failed (you may need to authenticate)"
}

Write-Host "Push completed successfully" -ForegroundColor Green

# If we added a temp remote with token, replace remote URL with original clean URL
if ($usedTempRemote -and $origRemoteUrl -eq $null){
    git remote set-url origin $RepoUrl
    Write-Host "Replaced remote URL to remove embedded token"
}

Write-Host "Done. Verify your repository on GitHub: $RepoUrl" -ForegroundColor Cyan
