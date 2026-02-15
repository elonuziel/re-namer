$targetFolder = Join-Path $PSScriptRoot "files_to_rename"

if (-not (Test-Path $targetFolder)) {
    Write-Host "Folder 'files_to_rename' not found." -ForegroundColor Red
    exit
}

Get-ChildItem -Path $targetFolder -File | ForEach-Object {
    $name = $_.BaseName
    $extension = $_.Extension
    
    # Reverse the name string
    $charArray = $name.ToCharArray()
    [Array]::Reverse($charArray)
    $reversedName = -join $charArray
    
    $newName = "$reversedName$extension"
    
    try {
        Rename-Item -Path $_.FullName -NewName $newName -ErrorAction Stop
        Write-Host "Renamed: '$($_.Name)' -> '$newName'"
    }
    catch {
        Write-Host "Error renaming '$($_.Name)': $_" -ForegroundColor Red
    }
}
