$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot -Parent

dotnet build (Join-Path $PSScriptRoot 'ali/ALIM3801SelfTests.csproj') -c Release
if ($LASTEXITCODE -ne 0) { throw "ALi selftest build failed ($LASTEXITCODE)." }

& (Join-Path $PSScriptRoot 'ali/bin/Release/net11.0-windows/ALIM3801SelfTests.exe')
if ($LASTEXITCODE -ne 0) { throw "ALi selftests failed ($LASTEXITCODE)." }
