# File Re-namer

This project contains scripts to rename all files in a specific directory (`files_to_rename`). The scripts reverse the filename while keeping the file extension intact.

**Example:**
*   Original: `ABC.mp3`
*   Renamed: `CBA.mp3`

## Usage

1.  Place the files you want to rename into the `files_to_rename` folder.
2.  Run one of the scripts below depending on your preference.

### Python

Requires Python installed.

```bash
python rename_files.py
```

### PowerShell

Run the PowerShell script directly.

```powershell
.\rename_files.ps1
```

*Note: You may need to set your execution policy to allow scripts (e.g., `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser`).*

### Windows Batch

Run the batch file.

```cmd
rename_files.bat
```

## Structure

*   `files_to_rename/`: Directory where files should be placed.
*   `rename_files.py`: Python script for renaming.
*   `rename_files.ps1`: PowerShell script for renaming.
*   `rename_files.bat`: Batch script for renaming.
