param(
    $fast,
    $ScriptDir = $PSScriptRoot
)
Set-Location $ScriptDir
$ErrorActionPreference = "Stop"
. ../../deps/spiral/scripts/core.ps1
. ../../deps/spiral/lib/spiral/lib.ps1

$livebook = Join-Path ($env:SPIRAL_CELLS_ROOT ? $env:SPIRAL_CELLS_ROOT : (Join-Path $ScriptDir "../../deps/spiral/apps/cells")) "spi/run_notebook.ps1"
$notebook = Join-Path $ScriptDir "physics.spi"
$log = @(pwsh -NoProfile -File $livebook --path $notebook --livemd --output-path "$notebook.ipynb" 2>&1 | ForEach-Object { "$_" })
$notebookExit = $LASTEXITCODE
$log | Where-Object { $_ -like 'spiral-tests *' } | ForEach-Object { Write-Output "apps/physics / physics / $_" }
if ($notebookExit -ne 0) { $log | Select-Object -Last 30 | ForEach-Object { Write-Output "apps/physics / physics / $_" }; throw "apps/physics / physics.spi notebook exited $notebookExit" }
Write-Output "apps/physics / physics / notebook green"
