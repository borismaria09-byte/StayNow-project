# Run the Sprint 5 regression on the agreed Windows test machine.
[CmdletBinding()]
param(
    [string]$MavenPath,
    [string]$OutputDirectory = [Environment]::GetFolderPath('Desktop')
)

$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $false

if ([Environment]::OSVersion.Platform -ne [PlatformID]::Win32NT) {
    throw 'Run this script on the agreed Windows test machine.'
}

$repository = 'https://github.com/borismaria09-byte/StayNow-project.git'
$baseline = '65d6a84ab85b8c79749ff102334c13337160bd4b'
$git = (Get-Command git -CommandType Application -ErrorAction Stop | Select-Object -First 1).Source
if (-not $MavenPath) {
    $mavenCommand = Get-Command mvn.cmd -CommandType Application -ErrorAction SilentlyContinue |
        Select-Object -First 1
    if ($mavenCommand) {
        $MavenPath = $mavenCommand.Source
    } else {
        $mavenFolder = 'Downloads\apache-maven-3.10.0-bin\apache-maven-3.10.0\bin\mvn.cmd'
        $MavenPath = Join-Path $env:USERPROFILE $mavenFolder
    }
}
if (-not (Test-Path -LiteralPath $MavenPath -PathType Leaf)) {
    throw 'Maven was not found. Add mvn.cmd to PATH or pass -MavenPath with its full path.'
}
$MavenPath = (Resolve-Path -LiteralPath $MavenPath).Path
if (-not $OutputDirectory) {
    $OutputDirectory = (Get-Location).Path
}
New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null

$runId = (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [Guid]::NewGuid().ToString('N').Substring(0, 6)
$runDirectory = Join-Path ([IO.Path]::GetTempPath()) "StayNow-Sprint5-$runId"
$checkout = Join-Path $runDirectory 'checkout'
$evidence = Join-Path $runDirectory 'evidence'
$zip = Join-Path $OutputDirectory "StayNow-Sprint5-Windows-$runId.zip"
New-Item -ItemType Directory -Path $evidence -Force | Out-Null

& $git clone --quiet --no-checkout $repository $checkout
if ($LASTEXITCODE -ne 0) {
    throw 'Could not clone StayNow. Check Git and access to GitHub.'
}
& $git -C $checkout checkout --quiet --detach $baseline
if ($LASTEXITCODE -ne 0) {
    throw "Could not check out baseline $baseline."
}
$commit = (& $git -C $checkout rev-parse HEAD).Trim()
if ($LASTEXITCODE -ne 0 -or $commit -ne $baseline) {
    throw "Unexpected checkout SHA: $commit."
}

$module = Join-Path $checkout 'code/modules/staynow/v2'
$rootPom = Join-Path $checkout 'pom.xml'
$os = Get-CimInstance Win32_OperatingSystem
$chromeLocations = @($env:ProgramFiles, ${env:ProgramFiles(x86)}, $env:LOCALAPPDATA) |
    Where-Object { $_ } |
    ForEach-Object { Join-Path $_ 'Google\Chrome\Application\chrome.exe' }
$chrome = $chromeLocations | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf } |
    Select-Object -First 1
$chromeVersion = if ($chrome) { (Get-Item -LiteralPath $chrome).VersionInfo.ProductVersion } else { 'Not found in standard locations' }
$environmentLog = Join-Path $evidence 'environment.txt'
@(
    "Started: $(Get-Date -Format o)"
    "git rev-parse HEAD: $commit"
    "OS: $($os.Caption), $($os.Version), build $($os.BuildNumber)"
    "Chrome: $chromeVersion"
    "Working directory: code/modules/staynow/v2"
) | Set-Content -LiteralPath $environmentLog -Encoding UTF8

function Invoke-MavenLogged {
    param([string[]]$MavenArguments, [string]$LogPath)

    $ErrorActionPreference = 'Continue'
    & $MavenPath @MavenArguments 2>&1 |
        ForEach-Object {
            $line = $_.ToString()
            Add-Content -LiteralPath $LogPath -Encoding UTF8 -Value $line
            Write-Host $line
        }
    return $LASTEXITCODE
}

$suites = @(
    @{
        Name = 'junit-v2'
        Classes = @('BorysTest', 'MironenkoTest', 'MykhailenkoTest', 'ProtsenkoTest', 'VoloshynTest')
        Prefix = 'ua.kpi.tzyapz.staynow'
        Source = Join-Path $module 'target/surefire-reports'
        Options = @()
    }
    @{
        Name = 'webdriver-demo'
        Classes = @('BorysUiTest', 'MironenkoUiTest', 'MykhailenkoUiTest', 'ProtsenkoUiTest', 'VoloshynUiTest')
        Prefix = 'ua.kpi.tzyapz.staynow.ui'
        Source = Join-Path $checkout 'target/surefire-reports'
        Options = @('-DexcludedGroups=none', '-f', $rootPom)
    }
)

$missing = @()
Push-Location -LiteralPath $module
try {
    $versionExit = Invoke-MavenLogged -MavenArguments @('-version') -LogPath $environmentLog
    if ($versionExit -ne 0) {
        throw 'Maven could not start. Check JAVA_HOME and the installed JDK.'
    }
    foreach ($suite in $suites) {
        $log = Join-Path $evidence ($suite.Name + '.log')
        $classSelection = '-Dtest=' + ($suite.Classes -join ',')
        $arguments = @('-B', '-ntp', $classSelection) + $suite.Options + @('test')
        "mvn $($arguments -join ' ')" | Set-Content -LiteralPath $log -Encoding UTF8
        $exitCode = Invoke-MavenLogged -MavenArguments $arguments -LogPath $log
        "$($suite.Name) Maven exit code: $exitCode" | Add-Content -LiteralPath $environmentLog
        $destination = Join-Path $evidence $suite.Name
        New-Item -ItemType Directory -Path $destination | Out-Null

        foreach ($class in $suite.Classes) {
            $className = "$($suite.Prefix).$class"
            foreach ($name in @("TEST-$className.xml", "$className.txt")) {
                $report = Join-Path $suite.Source $name
                if (Test-Path -LiteralPath $report -PathType Leaf) {
                    Copy-Item -LiteralPath $report -Destination $destination
                } else {
                    $missing += $name
                }
            }
        }
    }
} finally {
    Pop-Location
    "Finished: $(Get-Date -Format o)" | Add-Content -LiteralPath $environmentLog
    if ($missing.Count -gt 0) {
        "Missing reports: $($missing -join ', ')" | Add-Content -LiteralPath $environmentLog
    }
    Compress-Archive -LiteralPath $evidence -DestinationPath $zip
    Write-Host "Evidence ZIP: $zip"
}

if ($missing.Count -gt 0) {
    Write-Warning 'Some Surefire reports are missing. Send the ZIP with logs so the failure can be diagnosed.'
}
