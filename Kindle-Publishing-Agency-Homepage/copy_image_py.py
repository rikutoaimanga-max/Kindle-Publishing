import shutil
import os
import sys

# Copy the uploaded hero image
src = r"C:\Users\PC_User\.gemini\antigravity\brain\5a7ccccb-bf37-4041-992a-7b37af62f90f\uploaded_media_1_1770112165694.png"
dst = r"c:\Users\PC_User\OneDrive\デスクトップ\kindle出版制作代行HP① - コピー\Kindle-Publishing-Agency-Homepage\images\hero-new-v6.png"

if os.path.exists(src):
    print(f"Found source file: {src}")
    try:
        shutil.copy2(src, dst)
        print(f"Success: Copied to {dst}")
    except Exception as e:
        print(f"Error copying file: {e}")
else:
    print(f"Error: Source file not found: {src}")
