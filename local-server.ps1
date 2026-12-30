$ErrorActionPreference = "Stop"
$root = Join-Path $PSScriptRoot "prototype"
$index = Join-Path $root "index.html"
if (!(Test-Path $index)) {
  Write-Host "Cannot find prototype/index.html. Keep START_GAME.bat, local-server.ps1 and prototype folder together." -ForegroundColor Red
  Read-Host "Press Enter to close"
  exit 1
}
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://127.0.0.1:8765/")
try { $listener.Start() } catch {
  Write-Host "Could not start local game server on port 8765: $($_.Exception.Message)" -ForegroundColor Red
  Read-Host "Press Enter to close"
  exit 1
}
$url = "http://127.0.0.1:8765/"
Write-Host "HELLGATE: SHENZHEN is running at $url" -ForegroundColor Green
Write-Host "Keep this window open while playing. Press Ctrl+C to stop."
Start-Process $url
$mime = @{".html"="text/html; charset=utf-8";".js"="text/javascript; charset=utf-8";".css"="text/css; charset=utf-8";".json"="application/json";".png"="image/png";".jpg"="image/jpeg";".svg"="image/svg+xml";".glb"="model/gltf-binary";".gltf"="model/gltf+json";".wasm"="application/wasm"}
while ($listener.IsListening) {
  $ctx = $listener.GetContext()
  try {
    $path = [Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath.TrimStart('/'))
    if ([string]::IsNullOrWhiteSpace($path)) { $path = "index.html" }
    $full = [System.IO.Path]::GetFullPath((Join-Path $root $path))
    if (!$full.StartsWith([System.IO.Path]::GetFullPath($root), [System.StringComparison]::OrdinalIgnoreCase) -or !(Test-Path $full -PathType Leaf)) {
      $ctx.Response.StatusCode = 404
      $bytes = [Text.Encoding]::UTF8.GetBytes("Not found")
    } else {
      $bytes = [System.IO.File]::ReadAllBytes($full)
      $ext = [System.IO.Path]::GetExtension($full).ToLowerInvariant()
      if ($mime.ContainsKey($ext)) { $ctx.Response.ContentType = $mime[$ext] } else { $ctx.Response.ContentType = "application/octet-stream" }
      $ctx.Response.Headers.Add("Cache-Control","no-store")
      $ctx.Response.StatusCode = 200
    }
    $ctx.Response.ContentLength64 = $bytes.Length
    $ctx.Response.OutputStream.Write($bytes,0,$bytes.Length)
  } catch {
    try { $ctx.Response.StatusCode = 500 } catch {}
  } finally {
    $ctx.Response.OutputStream.Close()
  }
}
