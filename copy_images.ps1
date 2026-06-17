$src = "C:\Users\86130\.hanako\session-files\033286c5ae2fb65edddbb1b8"
$dst = "C:\Users\86130\Desktop\OH-WorkSpace\leishi-jidian"

# Find and copy 3 images
$patterns = @("mqhig42t", "mqhig9mn", "mqhifn41")
$names = @("img-warehouse-1.jpg", "img-warehouse-2.jpg", "img-warehouse-3.jpg")

for ($i = 0; $i -lt $patterns.Length; $i++) {
    $file = Get-ChildItem -Path $src -Filter "*$($patterns[$i])*" -File | Select-Object -First 1
    if ($file) {
        Copy-Item $file.FullName (Join-Path $dst $names[$i]) -Force
        Write-Host "Copied $($file.Name) -> $($names[$i])"
    }
}
Write-Host "Done"
