$machine = Get-Content '{PATH of vscode_machine.txt}' -Raw
$path    = Get-Content '{PATH of vscode_path.txt}' -Raw

$machine = $machine.Trim()
$path    = $path.Trim()

$uri = "vscode-remote://ssh-remote+$machine$path"

Start-Process "code" -ArgumentList "--folder-uri", $uri