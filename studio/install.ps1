# ClaudeBuilder Studio for Windows: installs the program for this user and adds /claudebuilder to Claude Code.
# Started by "Install ClaudeBuilder.cmd". Running it again updates an older version. -Uninstall takes everything away again
# (what you made in Documents\ClaudeBuilder and your settings stay).
param([switch]$Uninstall)
$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path

function Find-Program($name) {
    $c = Get-Command $name -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($c) { return $c.Source }
    foreach ($d in @((Join-Path $HOME ".local/bin"), (Join-Path $HOME ".cargo/bin"))) {
        foreach ($end in @("", ".exe")) {
            $f = Join-Path $d ($name + $end)
            if (Test-Path -LiteralPath $f -PathType Leaf) { return $f }
        }
    }
    return $null
}

function Invoke-Program($what, $file, $arguments) {
    & $file @arguments
    if ($LASTEXITCODE -ne 0) { throw "$what did not work (code $LASTEXITCODE)." }
}

$uv = Find-Program "uv"
$old = Find-Program "claudebuilder"
if ($old) {
    # a running studio keeps its files open; older versions do not know this command
    try { & $old studio --stop 2>&1 | Out-Null } catch { }
}

if ($Uninstall) {
    if ($old) { try { & $old studio --uninstall 2>&1 | Out-Null } catch { } }
    if ($uv) { Invoke-Program "Removing ClaudeBuilder" $uv @("tool", "uninstall", "claudebuilder") }
    Write-Host "ClaudeBuilder is removed. What you made is still in Documents\ClaudeBuilder."
    exit 0
}

$wheel = Get-ChildItem -LiteralPath $here -Filter "claudebuilder-*.whl" | Sort-Object Name | Select-Object -Last 1
if (-not $wheel) { throw "The file claudebuilder-....whl is missing next to this script. Unpack the whole zip first, then start again." }

if (-not $uv) {
    Write-Host "1/3  Installing uv, which brings Python along (https://docs.astral.sh/uv/) ..."
    $shell = (Get-Process -Id $PID).Path
    & $shell -NoProfile -ExecutionPolicy ByPass -Command "irm https://astral.sh/uv/install.ps1 | iex"
    $uv = Find-Program "uv"
    if (-not $uv) { throw "uv was installed, but this window does not find it. Close the window and start the installer again." }
} else { Write-Host "1/3  uv is there." }

Write-Host "2/3  Installing ClaudeBuilder (the first time takes a few minutes) ..."
Invoke-Program "Installing ClaudeBuilder" $uv @("tool", "install", "--force", "--python", "3.12", $wheel.FullName)
$bin = (& $uv tool dir --bin | Select-Object -First 1).Trim()
$program = Get-ChildItem -LiteralPath $bin -Filter "claudebuilder*" | Where-Object { $_.BaseName -eq "claudebuilder" } | Select-Object -First 1
if (-not $program) { throw "claudebuilder is not in $bin." }

# the exporter that turns a model into the file the Customizable Player Models mod reads
$data = if ($env:CLAUDEBUILDER_HOME) { $env:CLAUDEBUILDER_HOME } else { Join-Path $HOME ".claudebuilder" }
New-Item -ItemType Directory -Force -Path $data | Out-Null
$jar = Join-Path $here "cpm-validator.jar"
if (Test-Path -LiteralPath $jar) { Copy-Item -LiteralPath $jar -Destination (Join-Path $data "cpm-validator.jar") -Force }

Write-Host "3/3  Adding /claudebuilder to Claude ..."
Invoke-Program "Adding the command" $program.FullName @("studio", "--install")

Write-Host ""
Write-Host "Done. Open the Claude app, go to Code, start a new session on this computer and type  /claudebuilder"
Write-Host ""
& $program.FullName studio --check
exit 0
