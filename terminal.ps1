# TERRA-NULL // ARCHIVE TERMINAL
# Transparent puzzle simulation. Review this source before running it.
$ErrorActionPreference = 'Stop'
try {
    [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
    $Host.UI.RawUI.WindowTitle = 'TERRA-NULL // ARCHIVE TERMINAL'
} catch {}

# Persistent user settings are stored in LocalAppData, not in the repository folder.
$root = Join-Path $env:LOCALAPPDATA 'TERRA-NULL'
if (-not (Test-Path -LiteralPath $root)) {
    New-Item -ItemType Directory -Path $root -Force | Out-Null
}
$timerFile = Join-Path $root 'NEXT_TRANSMISSION.txt'
$cipherText = '1YDX DQ1X 73WK WC4X'
$expectedCommand = 'OPENRECORD003'

# Demo timer: 24 hours from first launch. The organizer can edit the text file
# under %LOCALAPPDATA%\TERRA-NULL to set a shared launch date/time.
if (-not (Test-Path -LiteralPath $timerFile)) {
    $defaultTime = (Get-Date).AddHours(24)
    $defaultTime.ToString('yyyy-MM-dd HH:mm:ss') | Set-Content -LiteralPath $timerFile -Encoding ASCII
}

function Get-ReleaseTime {
    $raw = (Get-Content -LiteralPath $timerFile -Raw).Trim()
    $culture = [Globalization.CultureInfo]::InvariantCulture
    return [datetime]::ParseExact($raw, 'yyyy-MM-dd HH:mm:ss', $culture)
}

function Write-Accent([string]$text) {
    Write-Host $text -ForegroundColor Red
}

function Show-Header {
    Clear-Host
    Write-Host ''
    Write-Host '  ╔══════════════════════════════════════════════════════════╗' -ForegroundColor DarkRed
    Write-Host '  ║                     T E R R A - N U L L                  ║' -ForegroundColor Gray
    Write-Host '  ║                       THE LAST LAYER                     ║' -ForegroundColor Gray
    Write-Host '  ╚══════════════════════════════════════════════════════════╝' -ForegroundColor DarkRed
    Write-Host ''
    Write-Accent '  ARCHIVE NODE: TN-001     //     ACCESS: RESTRICTED'
    Write-Host '  RECORD 002  //  ENCRYPTED COMMAND CHANNEL' -ForegroundColor Gray
    Write-Host '  ----------------------------------------------------------' -ForegroundColor DarkGray
}

function Show-DataStream {
    Write-Host '  INITIALIZING ARCHIVE MEMORY...' -ForegroundColor DarkGray
    for ($i = 0; $i -lt 9; $i++) {
        $parts = 1..6 | ForEach-Object {
            $bytes = 1..4 | ForEach-Object { '{0:X2}' -f (Get-Random -Minimum 0 -Maximum 256) }
            $bytes -join ''
        }
        $line = '  ' + ($parts -join '  ')
        $color = if ($i % 3 -eq 0) { 'DarkRed' } else { 'DarkGray' }
        Write-Host $line -ForegroundColor $color
        Start-Sleep -Milliseconds 90
    }
    Write-Host ''
    Write-Host '  MEMORY INDEX: 0x7A-NULL-29' -ForegroundColor Gray
    Write-Host '  SIGNAL STATE: UNRESOLVED' -ForegroundColor Red
    Write-Host ''
}

function Show-Hint([int]$level) {
    switch ($level) {
        1 { Write-Host '  HINT 01: The alphabet contains A-Z followed by 0-9.' -ForegroundColor Yellow }
        2 { Write-Host '  HINT 02: The first layer uses the repeating key TERRA.' -ForegroundColor Yellow }
        3 { Write-Host '  HINT 03: Undo the NULL column shuffle first; then subtract the repeating TERRA key and the +3-per-position drift.' -ForegroundColor Yellow }
        default { Write-Host '  No more hints are available.' -ForegroundColor DarkYellow }
    }
}

function Show-Countdown([datetime]$releaseTime) {
    $remaining = $releaseTime - (Get-Date)
    if ($remaining.TotalSeconds -le 0) {
        $line = '  TRANSMISSION WINDOW: OPEN  //  RECORD 003 RELEASE WINDOW REACHED'
        Write-Host ("`r" + $line.PadRight(92)) -NoNewline -ForegroundColor Green
        return $true
    }
    $days = [int][Math]::Floor($remaining.TotalDays)
    $hours = $remaining.Hours
    $minutes = $remaining.Minutes
    $seconds = $remaining.Seconds
    $line = ('  NEXT TRANSMISSION: {0:yyyy-MM-dd HH:mm:ss} LOCAL  //  T - {1:00}:{2:00}:{3:00}:{4:00}' -f $releaseTime, $days, $hours, $minutes, $seconds)
    Write-Host ("`r" + $line.PadRight(92)) -NoNewline -ForegroundColor Red
    return $false
}

Show-Header
Show-DataStream
$hintLevel = 0
$lastSecond = -1

Write-Host '  ENCRYPTED COMMAND:' -ForegroundColor Gray
Write-Accent ('  ' + $cipherText)
Write-Host ''
Write-Host '  This is a fictional ARCHIVE command, not an operating-system command.' -ForegroundColor DarkGray
Write-Host '  Recover it to request access to the next record.' -ForegroundColor DarkGray
Write-Host ''
Write-Host '  [D] DECODE   [H] HINT   [R] REFRESH   [Q] QUIT' -ForegroundColor Gray
Write-Host ''

while ($true) {
    try {
        $releaseTime = Get-ReleaseTime
    } catch {
        Write-Host '  TIMER CONFIG ERROR. Edit NEXT_TRANSMISSION.txt in %LOCALAPPDATA%\TERRA-NULL.' -ForegroundColor Red
        break
    }

    $now = Get-Date
    if ($now.Second -ne $lastSecond) {
        $lastSecond = $now.Second
        $null = Show-Countdown -releaseTime $releaseTime
    }

    if ([Console]::KeyAvailable) {
        $pressed = [Console]::ReadKey($true).Key
        switch ($pressed) {
            'D' {
                Write-Host ''
                $answer = Read-Host '  ENTER RECOVERED ARCHIVE COMMAND'
                $normalized = ($answer -replace '[^A-Za-z0-9]', '').ToUpperInvariant()
                if ($normalized -eq $expectedCommand) {
                    Write-Host ''
                    Write-Accent '  ACCESS GRANTED // RECORD 003 IDENTIFIED'
                    Write-Host '  Your command has been accepted by the archive.' -ForegroundColor Green
                } else {
                    Write-Host '  ACCESS DENIED // COMMAND NOT RECOGNIZED' -ForegroundColor Red
                }
                Start-Sleep -Milliseconds 900
                $lastSecond = -1
            }
            'H' {
                Write-Host ''
                $hintLevel++
                Show-Hint $hintLevel
                Start-Sleep -Milliseconds 250
                $lastSecond = -1
            }
            'R' {
                Show-Header
                Write-Accent ('  ' + $cipherText)
                Write-Host '  [D] DECODE   [H] HINT   [R] REFRESH   [Q] QUIT' -ForegroundColor Gray
                $lastSecond = -1
            }
            'Q' { break }
        }
        if ($pressed -eq 'Q') { break }
    }
    Start-Sleep -Milliseconds 120
}

Write-Host ''
Write-Host '  SESSION CLOSED. THE ARCHIVE REMAINS.' -ForegroundColor DarkGray
Write-Host ''
