$src = "C:\Users\PC_User\.gemini\antigravity\brain\b97161de-da80-4600-a771-28ec2c918158\hero_person_styled_1770062978775.png"
$dest = "images\hero-person.png"
if (Test-Path $src) {
    Copy-Item -Path $src -Destination $dest -Force
    Write-Host "Success: Copied to $dest"
} else {
    Write-Host "Error: Source file not found at $src"
}
