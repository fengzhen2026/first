$root = 'C:\Users\Administrator\AppData\Local'
$results = @()
Get-ChildItem $root -Force | ForEach-Object {
    $entry = $_
    try {
        if ($entry.PSIsContainer) {
            $sum = 0
            Get-ChildItem -Path $entry.FullName -Recurse -Force -ErrorAction SilentlyContinue | ForEach-Object {
                if (-not $_.PSIsContainer) {
                    try { $sum += $_.Length } catch { }
                }
            }
            $results += [PSCustomObject]@{Name=$entry.Name; Type='Directory'; Size=$sum}
        } else {
            $results += [PSCustomObject]@{Name=$entry.Name; Type='File'; Size=$entry.Length}
        }
    } catch { $results += [PSCustomObject]@{Name=$entry.Name; Type='Unknown'; Size=0} }
}
$results | Sort-Object Size -Descending | Select-Object -First 60 | Format-Table @{Label='Size(GB)';Expression={[math]::Round($_.Size/1GB,2)}},@{Label='Size(MB)';Expression={[math]::Round($_.Size/1MB,1)}},Type,Name -AutoSize
