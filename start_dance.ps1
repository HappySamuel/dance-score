# 在本机开一个只给自己用的小网页服务器（localhost），再用全屏的浏览器窗口打开游戏。
# 这样 YouTube 才肯在页面里播放音乐；摄像头也照常可用。
# 黑窗口在后台隐藏运行；游戏页面一关闭，这个小服务器会自动结束。
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$port = 8000
$url = "http://localhost:$port/dance.html"

# 第一次运行时，在同一文件夹生成一个带“一群人跳舞”图标的快捷方式
$lnk = Join-Path $root '跳舞打分器.lnk'
if (-not (Test-Path -LiteralPath $lnk) -and (Test-Path -LiteralPath (Join-Path $root 'dance.ico'))) {
  try {
    $sc = (New-Object -ComObject WScript.Shell).CreateShortcut($lnk)
    $sc.TargetPath = Join-Path $root 'start_dance.bat'; $sc.WorkingDirectory = $root
    $sc.IconLocation = (Join-Path $root 'dance.ico') + ',0'; $sc.WindowStyle = 7; $sc.Description = 'AI 舞蹈打分器'
    $sc.Save()
  } catch {}
}

# 找 Chrome（找不到就用 Edge，再不行就用默认浏览器），用“应用窗口 + 全屏”打开：没有地址栏，也盖住任务栏
function Find-Browser {
  $cands = @()
  foreach ($k in 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\chrome.exe', 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\chrome.exe', 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\msedge.exe') {
    try { $v = (Get-ItemProperty -LiteralPath $k -ErrorAction Stop).'(default)'; if ($v) { $cands += $v } } catch {}
  }
  $cands += "$env:ProgramFiles\Google\Chrome\Application\chrome.exe", "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe", "$env:LocalAppData\Google\Chrome\Application\chrome.exe", "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe"
  foreach ($c in $cands) { if ($c -and (Test-Path -LiteralPath $c)) { return $c } }
  return $null
}
function Open-Game {
  $exe = Find-Browser
  if ($exe) { Start-Process -FilePath $exe -ArgumentList @("--app=$url", '--start-fullscreen') } else { Start-Process $url }
}

$l = New-Object System.Net.HttpListener
$l.Prefixes.Add("http://localhost:$port/")
try { $l.Start() } catch { Open-Game; exit }   # 端口已被占用：多半是上一次的还开着，直接再开一个游戏窗口
Open-Game

$last = Get-Date; $bye = $null
$pending = $l.BeginGetContext($null, $null)
while ($l.IsListening) {
  if ($pending.AsyncWaitHandle.WaitOne(1000)) {
    $c = $l.EndGetContext($pending)
    $pending = $l.BeginGetContext($null, $null)
    $last = Get-Date
    $p = [Uri]::UnescapeDataString($c.Request.Url.AbsolutePath.TrimStart('/'))
    if ($p -eq 'ping') { $bye = $null; $c.Response.StatusCode = 204 }
    elseif ($p -eq 'bye') { $bye = (Get-Date).AddSeconds(4); $c.Response.StatusCode = 204 }   # 页面关了（刷新会马上又 ping，取消退出）
    else {
      $bye = $null
      if (-not $p) { $p = 'dance.html' }
      $f = Join-Path $root $p
      # 只提供本文件夹里的 .html 文件，其他一概不给
      if ($p -notmatch '[\\/]' -and $p -like '*.html' -and (Test-Path -LiteralPath $f -PathType Leaf)) {
        $b = [IO.File]::ReadAllBytes($f)
        $c.Response.ContentType = 'text/html; charset=utf-8'
        $c.Response.OutputStream.Write($b, 0, $b.Length)
      } else { $c.Response.StatusCode = 404 }
    }
    $c.Response.Close()
  }
  $now = Get-Date
  if ($bye -and $now -gt $bye) { break }
  if (($now - $last).TotalSeconds -gt 180) { break }   # 3 分钟没任何动静（比如窗口早关了）也自动退出
}
try { $l.Stop() } catch {}
