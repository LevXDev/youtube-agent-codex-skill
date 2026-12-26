$ErrorActionPreference = 'Stop'
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$CodexSkills = Join-Path $env:USERPROFILE '.codex\skills'
$CodexYouTube = Join-Path $env:USERPROFILE '.codex\youtube'

New-Item -ItemType Directory -Force -Path $CodexSkills, $CodexYouTube | Out-Null

$skills = Get-ChildItem -Directory (Join-Path $RepoRoot 'skills') -Filter 'yt-*'
foreach ($s in $skills) {
  $dest = Join-Path $CodexSkills $s.Name
  if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
  Copy-Item -Recurse -Force $s.FullName $dest
  Write-Host "Installed $($s.Name) -> $dest"
}

$voiceDest = Join-Path $CodexYouTube 'voice.md'
if (-not (Test-Path $voiceDest)) {
  Copy-Item (Join-Path $RepoRoot 'templates\voice.md') $voiceDest
  Write-Host "Created starter voice profile -> $voiceDest"
} else {
  Write-Host "Kept existing voice profile -> $voiceDest"
}

Write-Host "`nDone! All $($skills.Count) YouTube skills are ready in OpenAI Codex (`$yt-script`, `$yt-package`, etc.)."
