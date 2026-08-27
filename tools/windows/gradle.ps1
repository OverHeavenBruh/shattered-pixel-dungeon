[CmdletBinding()]
param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]] $GradleArgs = @(':desktop:release')
)

$ErrorActionPreference = 'Stop'

$repoRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..\..')).Path
$androidStudioJdk = Join-Path $env:ProgramFiles 'Android\Android Studio\jbr'

$jdkCandidates = @()
if ($env:JAVA_HOME) {
    $jdkCandidates += $env:JAVA_HOME
}
$jdkCandidates += $androidStudioJdk

$selectedJdk = $jdkCandidates |
    Where-Object { $_ -and (Test-Path -LiteralPath (Join-Path $_ 'bin\javac.exe')) } |
    Select-Object -First 1

if (-not $selectedJdk) {
    throw 'JDK not found. Install JDK 21 or Android Studio with its bundled JBR.'
}

$env:JAVA_HOME = (Resolve-Path -LiteralPath $selectedJdk).Path
$env:Path = "$env:JAVA_HOME\bin;$env:Path"

$defaultAndroidSdk = Join-Path $env:LOCALAPPDATA 'Android\Sdk'
if (-not $env:ANDROID_HOME -and (Test-Path -LiteralPath $defaultAndroidSdk)) {
    $env:ANDROID_HOME = $defaultAndroidSdk
}
if (-not $env:ANDROID_SDK_ROOT -and $env:ANDROID_HOME) {
    $env:ANDROID_SDK_ROOT = $env:ANDROID_HOME
}

Push-Location -LiteralPath $repoRoot
try {
    & (Join-Path $repoRoot 'gradlew.bat') --no-daemon @GradleArgs
    exit $LASTEXITCODE
}
finally {
    Pop-Location
}
