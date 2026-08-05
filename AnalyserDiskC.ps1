$Path = "C:\"
Get-ChildItem $Path -Directory | ForEach-Object {
    $Folder = $_.FullName
    Write-Host "Check Directory: $Folder..." -ForegroundColor Cyan
    
    $size = (Get-ChildItem $Folder -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    
    if ($size -ne $null) {
        [PSCustomObject]@{
            "Folder Name" = $_.Name
            "Size (GB)"   = [math]::round(($size / 1GB), 2)
        }
    }
} | Sort-Object "Size (GB)" -Descending | Format-Table -AutoSize
