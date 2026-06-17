try {
    $client = New-Object System.Net.WebClient
    $result = $client.DownloadString("http://localhost:8765/img-1.jpg")
    Write-Host "img-1.jpg: OK"
} catch {
    Write-Host "img-1.jpg: FAIL - " + $_.Exception.Message
}

try {
    $client2 = New-Object System.Net.WebClient
    $result2 = $client2.DownloadString("http://localhost:8765/index.html")
    Write-Host "index.html: OK (" + $result2.Length + " chars)"
} catch {
    Write-Host "index.html: FAIL - " + $_.Exception.Message
}
