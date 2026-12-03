# 在本机开一个只给自己用的小网页服务器（localhost），再用 Chrome 打开游戏。
# 这样 YouTube 才肯在页面里播放音乐；摄像头也照常可用。关掉这个窗口就停止。
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$port = 8000
$Host.UI.RawUI.WindowTitle = '跳舞打分器'
try { $Host.UI.RawUI.BackgroundColor = 'Black'; Clear-Host } catch {}
# 第一次运行时，在同一文件夹生成一个带“一群人跳舞”图标的快捷方式（以后双击它即可，黑窗口会自动最小化）
$lnk = Join-Path $root '跳舞打分器.lnk'
if (-not (Test-Path -LiteralPath $lnk) -and (Test-Path -LiteralPath (Join-Path $root 'dance.ico'))) {
  try {
    $sc = (New-Object -ComObject WScript.Shell).CreateShortcut($lnk)
    $sc.TargetPath = Join-Path $root 'start_dance.bat'; $sc.WorkingDirectory = $root
    $sc.IconLocation = (Join-Path $root 'dance.ico') + ',0'; $sc.WindowStyle = 7; $sc.Description = 'AI 舞蹈打分器'
    $sc.Save(); Write-Host '已创建快捷方式：跳舞打分器（以后双击它就行）' -ForegroundColor Green
  } catch {}
}
Write-Host ''
Write-Host '   ♪  AI 舞蹈打分器  ♪' -ForegroundColor Cyan
Write-Host '   ──────────────────' -ForegroundColor DarkCyan
$l = New-Object System.Net.HttpListener
$l.Prefixes.Add("http://localhost:$port/")
try { $l.Start() } catch { Write-Host "端口 $port 被占用或无法启动：$_"; Read-Host "按 Enter 退出"; exit }
Write-Host "   游戏已在浏览器打开：http://localhost:$port/dance_v3_plus.html" -ForegroundColor Yellow
Write-Host "   玩完关掉这个窗口即可（它在任务栏里）" -ForegroundColor DarkGray
Start-Process "http://localhost:$port/dance_v3_plus.html"
while ($l.IsListening) {
  $c = $l.GetContext()
  $p = [Uri]::UnescapeDataString($c.Request.Url.AbsolutePath.TrimStart('/'))
  if (-not $p) { $p = 'dance_v3_plus.html' }
  $f = Join-Path $root $p
  # 只提供本文件夹里的 .html 文件，其他一概不给
  if ($p -notmatch '[\\/]' -and $p -like '*.html' -and (Test-Path -LiteralPath $f -PathType Leaf)) {
    $b = [IO.File]::ReadAllBytes($f)
    $c.Response.ContentType = 'text/html; charset=utf-8'
    $c.Response.OutputStream.Write($b, 0, $b.Length)
  } else { $c.Response.StatusCode = 404 }
  $c.Response.Close()
}
