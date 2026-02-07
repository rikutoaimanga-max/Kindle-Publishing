import shutil
import os

# Source file (The high quality one generated previously)
src = r"C:\Users\PC_User\.gemini\antigravity\brain\b97161de-da80-4600-a771-28ec2c918158\hero_person_final_1770077122730.png"

# Destination file
dst = r"images\hero-person.png"

print(f"Copying from: {src}")
print(f"To: {dst}")

try:
    if not os.path.exists(src):
        print("Error: Source file does not exist.")
    else:
        shutil.copy2(src, dst)
        if os.path.exists(dst):
            size = os.path.getsize(dst)
            print(f"Success! File copied. Size: {size} bytes")
        else:
            print("Error: Copy operation finished but destination file not found.")
except Exception as e:
    print(f"An error occurred: {e}")
