$src = "C:\Users\PC_User\.gemini\antigravity\brain\5a7ccccb-bf37-4041-992a-7b37af62f90f\uploaded_media_1770148648506.png"
$dst = "c:\Users\PC_User\OneDrive\デスクトップ\kindle出版制作代行HP① - コピー\Kindle-Publishing-Agency-Homepage\images\hero-person-v7.png"

if (Test-Path $src) {
    Copy-Item -Path $src -Destination $dst -Force
    Write-Host "Success: Copied to $dst" -ForegroundColor Green
} else {
    Write-Host "Error: Source file not found: $src" -ForegroundColor Red
}
