$content = [System.IO.File]::ReadAllText('build.ps1', [System.Text.Encoding]::UTF8)
$utf8Bom = New-Object System.Text.UTF8Encoding $true
[System.IO.File]::WriteAllText('build_bom.ps1', $content, $utf8Bom)
