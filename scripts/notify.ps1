<#
.SYNOPSIS
  자동 발행이 사람 손을 필요로 할 때 알린다.

.DESCRIPTION
  두 가지로 알린다.
    1) 토스트 알림 — 지금 PC를 보고 있으면 바로 눈에 띈다. 환경에 따라 실패할 수 있다.
    2) 바탕화면 표시 파일 — 알림을 놓쳐도 남는다. 이쪽이 본진이다.

  2026-11-10 ~ 12-02 에 로그인이 끊긴 걸 22일 동안 아무도 몰랐다. 로그에만 남겨서는
  소용이 없다는 게 그때 드러났다.

.PARAMETER Marker
  바탕화면 표시 파일 이름. 주면 만들고, -Clear 와 함께 주면 지운다.

.PARAMETER Clear
  알림을 띄우지 않고 표시 파일만 지운다. 정상 복구됐을 때 쓴다.

.EXAMPLE
  powershell -File scripts\notify.ps1 -Title "AI 자동 발행 중단" -Message "claude auth login 필요" -Marker "자동발행-중단.txt"
  powershell -File scripts\notify.ps1 -Clear -Marker "자동발행-중단.txt"
#>
[CmdletBinding()]
param(
  [string]$Title = '',
  [string]$Message = '',
  [string]$Marker = '',
  [switch]$Clear
)

$ErrorActionPreference = 'Continue'

function Get-DesktopPath {
  # OneDrive 로 옮겨진 바탕화면도 이 방식이면 맞게 찾는다.
  $p = [Environment]::GetFolderPath('Desktop')
  if ($p -and (Test-Path -LiteralPath $p)) { return $p }
  return $env:USERPROFILE
}

$markerPath = $null
if ($Marker) { $markerPath = Join-Path (Get-DesktopPath) $Marker }

# ── 복구됐을 때: 표시 파일만 지운다 ────────────────────────────────────────
if ($Clear) {
  if ($markerPath -and (Test-Path -LiteralPath $markerPath)) {
    try {
      [System.IO.File]::Delete($markerPath)
      Write-Host "알림 표시 파일을 지웠다: $markerPath"
    } catch {
      Write-Host "표시 파일을 지우지 못했다: $($_.Exception.Message)"
    }
  }
  return
}

if (-not $Title) { $Title = '자동 발행 알림' }

# ── 1) 토스트 알림 (되면 좋고, 안 되면 넘어간다) ──────────────────────────
$toastShown = $false
try {
  [void][Windows.UI.Notifications.ToastNotificationManager, Windows.UI.Notifications, ContentType = WindowsRuntime]
  $xml = [Windows.UI.Notifications.ToastNotificationManager]::GetTemplateContent(
    [Windows.UI.Notifications.ToastTemplateType]::ToastText02)
  $texts = $xml.GetElementsByTagName('text')
  $texts.Item(0).AppendChild($xml.CreateTextNode($Title)) | Out-Null
  $texts.Item(1).AppendChild($xml.CreateTextNode($Message)) | Out-Null
  $toast = New-Object Windows.UI.Notifications.ToastNotification $xml
  $aumid = '{1AC14E77-02E7-4E5D-B744-2EB1AE5198B7}\WindowsPowerShell\v1.0\powershell.exe'
  [Windows.UI.Notifications.ToastNotificationManager]::CreateToastNotifier($aumid).Show($toast)
  $toastShown = $true
} catch { }

if (-not $toastShown) {
  # 예비 수단. Windows 10 에서는 풍선 도움말이 토스트로 바뀌어 나온다.
  try {
    Add-Type -AssemblyName System.Windows.Forms
    Add-Type -AssemblyName System.Drawing
    $icon = New-Object System.Windows.Forms.NotifyIcon
    $icon.Icon = [System.Drawing.SystemIcons]::Warning
    $icon.BalloonTipTitle = $Title
    $icon.BalloonTipText = $Message
    $icon.Visible = $true
    $icon.ShowBalloonTip(20000)
    Start-Sleep -Seconds 10
    $icon.Visible = $false
    $icon.Dispose()
    $toastShown = $true
  } catch { }
}

# ── 2) 바탕화면 표시 파일 (놓쳐도 남는다) ─────────────────────────────────
$markerWritten = $false
if ($markerPath) {
  $body = @"
$Title

$Message

적힌 시각: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')

이 파일은 자동 발행이 다시 성공하면 저절로 사라집니다.
"@
  try {
    [System.IO.File]::WriteAllText($markerPath, $body, (New-Object System.Text.UTF8Encoding($true)))
    $markerWritten = $true
  } catch { }
}

Write-Host ("알림: 토스트 {0} / 바탕화면 파일 {1}" -f
  $(if ($toastShown) { '표시' } else { '실패' }),
  $(if ($markerWritten) { $markerPath } else { '실패' }))
