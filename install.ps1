# One-line installer for Terminal Dou Dizhu (https://github.com/tui-game/doudizhu)
# Downloads the prebuilt native Windows executable from GitHub Releases (no Python required).
#
# Usage:
#   irm https://raw.githubusercontent.com/tui-game/doudizhu/main/install.ps1 | iex
$ErrorActionPreference = "Stop"

$Repo = "tui-game/doudizhu"
$Asset = "ddz-windows-x64.zip"
$Version = if ($env:DDZ_VERSION) { $env:DDZ_VERSION } else { "latest" }
$InstallDir = if ($env:DDZ_INSTALL_DIR) { $env:DDZ_INSTALL_DIR } else { Join-Path $env:LOCALAPPDATA "ddz" }

if ($Version -eq "latest") {
    $Url = "https://github.com/$Repo/releases/latest/download/$Asset"
} else {
    $Url = "https://github.com/$Repo/releases/download/$Version/$Asset"
}

if ($env:DDZ_MIRROR) {
    $Url = "$($env:DDZ_MIRROR.TrimEnd('/'))/$Url"
}

$TmpDir = Join-Path ([System.IO.Path]::GetTempPath()) ("ddz_install_" + [System.Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Force -Path $TmpDir | Out-Null

try {
    $ZipPath = Join-Path $TmpDir $Asset
    Write-Host "==> 正在下载 $Asset..." -ForegroundColor Cyan
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest -Uri $Url -OutFile $ZipPath -UseBasicParsing

    Expand-Archive -Path $ZipPath -DestinationPath $TmpDir -Force
    New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null

    $TargetExe = Join-Path $InstallDir "ddz.exe"
    Move-Item -Path (Join-Path $TmpDir "ddz.exe") -Destination $TargetExe -Force

    # Add InstallDir to user PATH if not already present
    $UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
    $PathParts = @()
    if ($UserPath) {
        $PathParts = $UserPath -split ";" | Where-Object { $_ -ne "" }
    }
    if ($PathParts -notcontains $InstallDir) {
        $NewUserPath = ($PathParts + $InstallDir) -join ";"
        [Environment]::SetEnvironmentVariable("Path", $NewUserPath, "User")
    }
    if (($env:Path -split ";") -notcontains $InstallDir) {
        $env:Path = "$InstallDir;$env:Path"
    }

    Write-Host ""
    Write-Host "安装成功: $TargetExe" -ForegroundColor Green
    Write-Host "推荐使用 Windows Terminal 运行：" -ForegroundColor Cyan
    Write-Host "  ddz                         # 单机打 AI（默认摸鱼暗黑主题）"
    Write-Host "  ddz --host --name 你的昵称   # 房主开房（2~3 人联机，缺位自动补 AI）"
    Write-Host "  ddz --lan  --name 你的昵称   # 自动加入同局域网房间"
} finally {
    Remove-Item -Path $TmpDir -Recurse -Force -ErrorAction SilentlyContinue
}
