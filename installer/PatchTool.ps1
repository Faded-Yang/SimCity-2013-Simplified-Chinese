[CmdletBinding()]
param(
    [ValidateSet('install', 'uninstall')]
    [string]$Action = 'install',
    [string]$GameDir = ''
)

$ErrorActionPreference = 'Stop'
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$metaPath = Join-Path $scriptDir 'patch-info.json'

function Get-Sha256([string]$Path) {
    # Use .NET directly instead of Get-FileHash: Windows PowerShell 5.1 can be
    # launched with a PowerShell 7 PSModulePath (e.g. from another host), which
    # otherwise breaks module auto-loading of Microsoft.PowerShell.Utility.
    $sha = [System.Security.Cryptography.SHA256]::Create()
    $stream = [IO.File]::OpenRead($Path)
    try {
        $bytes = $sha.ComputeHash($stream)
    } finally {
        $stream.Dispose()
        $sha.Dispose()
    }
    return ([BitConverter]::ToString($bytes) -replace '-', '').ToLowerInvariant()
}

function Test-Admin {
    $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($identity)
    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

function Find-GameDir {
    $candidates = @()
    if ($env:ProgramFiles) {
        $candidates += (Join-Path $env:ProgramFiles 'EA Games\SimCity')
    }
    if (${env:ProgramFiles(x86)}) {
        $candidates += (Join-Path ${env:ProgramFiles(x86)} 'EA Games\SimCity')
    }
    $candidates += 'C:\Program Files\EA Games\SimCity'
    $candidates += $scriptDir

    $regPaths = @(
        'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*',
        'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*',
        'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'
    )
    foreach ($rp in $regPaths) {
        try {
            $apps = Get-ItemProperty -Path $rp -ErrorAction Stop
            foreach ($app in $apps) {
                if ($app.DisplayName -and $app.InstallLocation -and ($app.DisplayName -match 'SimCity')) {
                    $candidates += $app.InstallLocation
                }
            }
        } catch {
        }
    }

    foreach ($candidate in $candidates) {
        if (-not $candidate) { continue }
        $probe = Join-Path $candidate 'SimCityData\Locale\zh-tw\Data.package'
        if (Test-Path -LiteralPath $probe -PathType Leaf) {
            return (Resolve-Path -LiteralPath $candidate).Path
        }
    }
    return $null
}

function Resolve-GameDir([string]$Requested) {
    if ($Requested) {
        $clean = $Requested.Trim() -replace '^"|"$', ''
        if (-not (Test-Path -LiteralPath $clean -PathType Container)) {
            throw "指定的游戏目录不存在：$clean"
        }
        return (Resolve-Path -LiteralPath $clean).Path
    }

    $found = Find-GameDir
    if ($found) { return $found }

    Write-Host ''
    Write-Host '未自动找到 SimCity 安装目录。'
    Write-Host '请输入游戏安装目录（该目录下应包含 SimCityData 文件夹），例如：'
    Write-Host '  C:\Program Files\EA Games\SimCity'
    $entered = Read-Host '游戏目录'
    if (-not $entered) { throw '未提供游戏目录。' }
    $clean = $entered.Trim() -replace '^"|"$', ''
    if (-not (Test-Path -LiteralPath $clean -PathType Container)) {
        throw "游戏目录不存在：$clean"
    }
    return (Resolve-Path -LiteralPath $clean).Path
}

try {
    Write-Host '============================================================'
    Write-Host ' SimCity (2013) 简体中文补丁 - 安装/卸载工具'
    Write-Host '============================================================'
    Write-Host ''

    if (-not (Test-Admin)) {
        throw '此操作需要管理员权限。请关闭此窗口，右键单击 Install.cmd（或 Uninstall.cmd），选择“以管理员身份运行”。'
    }

    if (-not (Test-Path -LiteralPath $metaPath -PathType Leaf)) {
        throw '找不到 patch-info.json。请先完整解压发布包，不要只复制单个文件。'
    }
    $meta = Get-Content -LiteralPath $metaPath -Raw -Encoding UTF8 | ConvertFrom-Json
    $expectedOriginal = $meta.original_sha256.ToLowerInvariant()
    $expectedPackage = $meta.package_sha256.ToLowerInvariant()
    $packageFilename = $meta.package_filename

    $running = Get-Process -Name 'SimCity', 'SCLauncher' -ErrorAction SilentlyContinue
    if ($running) {
        throw '检测到 SimCity 或启动器仍在运行。请先完全退出游戏（以及启动器），再重新运行本工具。'
    }

    $resolvedGameDir = Resolve-GameDir $GameDir
    $targetDir = Join-Path $resolvedGameDir 'SimCityData\Locale\zh-tw'
    $dataPath = Join-Path $targetDir 'Data.package'
    $installedPath = Join-Path $targetDir $packageFilename

    Write-Host "游戏目录：$resolvedGameDir"
    Write-Host "目标语言目录：$targetDir"
    Write-Host ''

    if (-not (Test-Path -LiteralPath $dataPath -PathType Leaf)) {
        throw '未找到 SimCityData\Locale\zh-tw\Data.package。本补丁仅支持繁体中文（zh-tw）语言版本的 SimCity (2013)。'
    }

    if ((Get-Sha256 $dataPath) -ne $expectedOriginal) {
        $actual = Get-Sha256 $dataPath
        if ($Action -eq 'install') {
            throw "官方 Data.package 的 SHA-256 与本补丁适配的版本不一致，已停止安装以免破坏游戏。`n实际：$actual`n期望：$expectedOriginal"
        } else {
            Write-Host '提示：官方 Data.package 与补丁适配版本不一致；卸载操作只处理本补丁的覆盖包。' -ForegroundColor Yellow
        }
    }

    if ($Action -eq 'install') {
        $packagePath = Join-Path $scriptDir $packageFilename
        if (-not (Test-Path -LiteralPath $packagePath -PathType Leaf)) {
            throw "找不到补丁文件 $packageFilename。请确认已完整解压发布包，并让 $packageFilename 与本脚本位于同一目录。"
        }
        if ((Get-Sha256 $packagePath) -ne $expectedPackage) {
            throw '补丁文件校验失败：文件可能损坏或下载不完整，请重新下载发布包。'
        }

        if (Test-Path -LiteralPath $installedPath -PathType Leaf) {
            $existingHash = Get-Sha256 $installedPath
            if ($existingHash -eq $expectedPackage) {
                Write-Host '已安装相同版本的简体中文补丁，无需重复安装。'
                Write-Host ''
                Write-Host '请通过正常方式启动 SimCity，进入游戏确认。'
                exit 0
            }
            $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
            $backupPath = Join-Path $targetDir ($packageFilename + '.bak-' + $stamp)
            Copy-Item -LiteralPath $installedPath -Destination $backupPath -Force
            Write-Host "检测到旧版覆盖包，已备份到：$backupPath"
        }

        $tmp = Join-Path $targetDir ($packageFilename + '.tmp-' + [Guid]::NewGuid().ToString('N'))
        try {
            Copy-Item -LiteralPath $packagePath -Destination $tmp -Force
            if ((Get-Sha256 $tmp) -ne $expectedPackage) {
                throw '复制后的覆盖包校验失败，游戏文件未被替换。'
            }
            if (Test-Path -LiteralPath $installedPath -PathType Leaf) {
                [IO.File]::Replace($tmp, $installedPath, $null)
            } else {
                [IO.File]::Move($tmp, $installedPath)
            }
        } finally {
            if (Test-Path -LiteralPath $tmp) {
                Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue
            }
        }

        if ((Get-Sha256 $installedPath) -ne $expectedPackage) {
            throw '安装后的覆盖包校验失败。请重新运行安装器。'
        }
        if ((Get-Sha256 $dataPath) -ne $expectedOriginal) {
            throw '检测到官方 Data.package 在安装过程中发生变化；请检查游戏完整性。'
        }

        Write-Host ''
        Write-Host '安装成功！' -ForegroundColor Green
        Write-Host "已写入：$installedPath"
        Write-Host "覆盖包 SHA-256：$expectedPackage"
        Write-Host '官方 Data.package 未改动。'
        Write-Host '请通过正常方式启动 SimCity（保持 zh-tw 语言），进入游戏确认简体中文显示。'
    } else {
        if (-not (Test-Path -LiteralPath $installedPath -PathType Leaf)) {
            Write-Host '未检测到已安装的简体中文覆盖包，无需卸载。'
            exit 0
        }
        $installedHash = Get-Sha256 $installedPath
        if ($installedHash -ne $expectedPackage) {
            throw "现有的 $packageFilename 并非本补丁当前版本（SHA-256：$installedHash），为避免误删其他文件，已停止。若确认要卸载，请手动删除该覆盖包。"
        }
        Remove-Item -LiteralPath $installedPath -Force
        if (Test-Path -LiteralPath $installedPath) {
            throw '删除覆盖包失败。请关闭游戏后，以管理员身份重试。'
        }
        Write-Host ''
        Write-Host '卸载成功！' -ForegroundColor Green
        Write-Host "已删除：$installedPath"
        Write-Host '游戏将恢复显示官方繁体中文。官方 Data.package 未被修改。'
        Write-Host '请重新启动 SimCity 确认。'
    }
    exit 0
} catch {
    Write-Host ''
    Write-Host ("操作失败：" + $_.Exception.Message) -ForegroundColor Red
    Write-Host ''
    Write-Host '常见原因：未以管理员身份运行、游戏或启动器未完全退出、游戏路径/语言版本不匹配、发布包未完整解压。'
    exit 1
}
