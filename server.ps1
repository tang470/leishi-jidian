$port = 8765
$root = "C:\Users\86130\Desktop\OH-WorkSpace\leishi-jidian"
$url = "http://localhost:" + $port + "/"

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add($url)
$listener.Start()

Write-Host ("========================================")
Write-Host "  Server started at: http://localhost:$port/"
Write-Host "  Serving files from: $root"
Write-Host ("========================================")

while ($listener.IsListening) {
    $context = $listener.GetContext()
    $request = $context.Request
    $response = $context.Response
    
    $urlPath = $request.Url.LocalPath
    if ($urlPath -eq "/") {
        $urlPath = "/index.html"
    }
    
    $relativePath = $urlPath.TrimStart("/")
    $filePath = [System.IO.Path]::Combine($root, $relativePath)
    
    Write-Host ("Request: " + $urlPath + " -> " + $filePath)
    
    if (Test-Path $filePath -PathType Leaf) {
        $bytes = [System.IO.File]::ReadAllBytes($filePath)
        
        $ext = [System.IO.Path]::GetExtension($filePath)
        $mime = switch ($ext) {
            ".html" { "text/html; charset=utf-8" }
            ".css"  { "text/css" }
            ".js"   { "application/javascript" }
            ".jpg"  { "image/jpeg" }
            ".jpeg" { "image/jpeg" }
            ".png"  { "image/png" }
            ".gif"  { "image/gif" }
            default { "application/octet-stream" }
        }
        
        $response.ContentType = $mime
        $response.ContentLength64 = $bytes.Length
        $response.OutputStream.Write($bytes, 0, $bytes.Length)
        $response.OutputStream.Close()
        
        Write-Host ("  -> 200 OK (" + $bytes.Length + " bytes, " + $mime + ")")
    } else {
        $response.StatusCode = 404
        $errMsg = "404 - File not found: " + $urlPath
        $errBytes = [System.Text.Encoding]::UTF8.GetBytes($errMsg)
        $response.OutputStream.Write($errBytes, 0, $errBytes.Length)
        $response.OutputStream.Close()
        
        Write-Host ("  -> 404 NOT FOUND")
    }
}
