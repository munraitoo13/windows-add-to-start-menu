Add-Type -AssemblyName Microsoft.VisualBasic

$target = $args[0]

if ([string]::IsNullOrWhiteSpace($target)) {
    exit
}

$item = Get-Item -LiteralPath $target -ErrorAction Stop

$name = [Microsoft.VisualBasic.Interaction]::InputBox(
    "Shortcut name:",
    "Add to Start Menu",
    $item.BaseName
)

if ([string]::IsNullOrWhiteSpace($name)) {
    exit
}

$safeName = $name -replace '[\\/:*?"<>|]', '_'

$startPrograms = [Environment]::GetFolderPath("StartMenu")
$linkPath = Join-Path $startPrograms "$safeName.lnk"

$ws = New-Object -ComObject WScript.Shell
$shortcut = $ws.CreateShortcut($linkPath)
$shortcut.TargetPath = $item.FullName

if ($item.PSIsContainer) {
    $shortcut.WorkingDirectory = $item.FullName
} else {
    $shortcut.WorkingDirectory = $item.DirectoryName
}

$shortcut.Save()

# Best-effort auto-pin attempt.
# Windows 11 may block/ignore this.
try {
    $shell = New-Object -ComObject Shell.Application
    $folder = $shell.Namespace($startPrograms)
    $app = $folder.ParseName("$safeName.lnk")
    $verb = $app.Verbs() | Where-Object {
        $_.Name -match "Pin to Start|Fixar em Iniciar"
    } | Select-Object -First 1

    if ($verb) {
        $verb.DoIt()
    }
} catch {}