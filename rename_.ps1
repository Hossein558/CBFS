$ErrorActionPreference = 'Stop'
$files = Get-ChildItem -Path "C:\Users\Hossein\Downloads\Compressed\CBFS" -Recurse -File
foreach ($file in $files) {
    if ($file.Name -match "(?i)\s*\+?\s*CRACK(ED)?") {
        $newName = $file.Name -replace "(?i)\s*\+?\s*CRACK(ED)?", ""
        Rename-Item -Path $file.FullName -NewName $newName -Force
    }
}
