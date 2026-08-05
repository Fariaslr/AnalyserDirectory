# Windows Disk Space Analyzer

A simple and efficient PowerShell script to scan any directory (like `C:\`) and find which folders are consuming the most disk space, safely ignoring system-locked file errors.

## 🚀 How to Run

1. Open **PowerShell as Administrator**.
2. Download the `DiskAnalyzer.ps1` file.
3. Run the script using the command:
   ```powershell
   .\DiskAnalyzer.ps1
   ```

*Note: If Windows blocks execution due to execution policies, run `Set-ExecutionPolicy RemoteSigned -Scope Process` before executing the script.*

## 📊 Features
- Scans root folders instantly.
- Avoids crashes by skipping system-protected files (`-ErrorAction SilentlyContinue`).
- Displays output in Gigabytes (GB) sorted from largest to smallest.
