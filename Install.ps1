param(
    [switch]$Uninstall
)

$baseKeyFile = "HKCU:\Software\Classes\*\shell\AddToStartMenu"
$baseKeyDir  = "HKCU:\Software\Classes\Directory\shell\AddToStartMenu"

if ($Uninstall) {
    Remove-Item $baseKeyFile -Recurse -Force -ErrorAction SilentlyContinue
    Remove-Item $baseKeyDir -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "Uninstalled Add to Start Menu context menu."
    exit
}

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$vbsPath = Join-Path $scriptDir "Add-ToStartMenu.vbs"

if (!(Test-Path $vbsPath)) {
    throw "Missing Add-ToStartMenu.vbs in: $scriptDir"
}

$commandFile = "wscript.exe `"$vbsPath`" `"%1`""
$commandDir  = "wscript.exe `"$vbsPath`" `"%V`""

New-Item $baseKeyFile -Force | Out-Null
New-Item "$baseKeyFile\command" -Force | Out-Null
Set-ItemProperty $baseKeyFile -Name "MUIVerb" -Value "Add to Start Menu"
Set-ItemProperty $baseKeyFile -Name "Icon" -Value "shell32.dll,44"
Set-ItemProperty "$baseKeyFile\command" -Name "(default)" -Value $commandFile

New-Item $baseKeyDir -Force | Out-Null
New-Item "$baseKeyDir\command" -Force | Out-Null
Set-ItemProperty $baseKeyDir -Name "MUIVerb" -Value "Add to Start Menu"
Set-ItemProperty $baseKeyDir -Name "Icon" -Value "shell32.dll,44"
Set-ItemProperty "$baseKeyDir\command" -Name "(default)" -Value $commandDir

Write-Host "Installed Add to Start Menu context menu."
Write-Host "Restart Explorer or sign out/in if it does not appear immediately."