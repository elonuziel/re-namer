# Get all subdirectories in the script's folder
$folders = Get-ChildItem -Path $PSScriptRoot -Directory

# Exit if no folders are found
if ($folders.Count -eq 0) {
    Write-Host "No folders found in current directory." -ForegroundColor Yellow
    exit
}

# List available folders
Write-Host "Available folders:" -ForegroundColor Cyan
for ($i = 0; $i -lt $folders.Count; $i++) {
    Write-Host "$($i + 1). $($folders[$i].Name)"
}

# Prompt user to select a folder
do {
    $selection = Read-Host "Select a folder (1-$($folders.Count))"
    if ($selection -match '^\d+$' -and [int]$selection -ge 1 -and [int]$selection -le $folders.Count) {
        $targetFolder = $folders[[int]$selection - 1].FullName
        break
    }
    Write-Host "Invalid selection. Please try again." -ForegroundColor Red
} while ($true)

# Show which folder is being processed
Write-Host "Processing folder: '$($folders[[int]$selection - 1].Name)'" -ForegroundColor Green

# Loop through all files in the selected folder
Get-ChildItem -Path $targetFolder -File | ForEach-Object {
    $name = $_.BaseName
    $extension = $_.Extension
    
    # Reverse the name string
    $charArray = $name.ToCharArray()
    [Array]::Reverse($charArray)
    $reversedName = -join $charArray
    
    # Construct new filename
    $newName = "$reversedName$extension"
    
    try {
        # Rename the file
        Rename-Item -Path $_.FullName -NewName $newName -ErrorAction Stop
        Write-Host "Renamed: '$($_.Name)' -> '$newName'"
    }
    catch {
        Write-Host "Error renaming '$($_.Name)': $_" -ForegroundColor Red
    }
}

Write-Host "Done."
Read-Host "Press Enter to exit..."
