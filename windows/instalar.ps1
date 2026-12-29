# Halftone - instalador leve (uso pessoal)
# Copia o programa para a pasta do usuario e cria atalhos na Area de Trabalho
# e no Menu Iniciar. Abre como aplicativo (janela propria, sem barra do navegador)
# usando o Microsoft Edge que ja vem no Windows. Nao instala nada pesado,
# nao pede senha de administrador e nao acessa a internet.
$ErrorActionPreference = 'Stop'
$origem = Split-Path -Parent $MyInvocation.MyCommand.Path
$destino = Join-Path $env:LOCALAPPDATA 'Halftone'
New-Item -ItemType Directory -Force -Path $destino | Out-Null
foreach ($arq in @('index.html','manifest.webmanifest','icone.svg','sw.js','desinstalar.bat')) {
    $de = Join-Path $origem $arq
    if (Test-Path $de) { Copy-Item $de (Join-Path $destino $arq) -Force }
}
# Acha o Edge
$edge = $null
foreach ($caminho in @(
    "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe",
    "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
    "$env:LOCALAPPDATA\Microsoft\Edge\Application\msedge.exe")) {
    if (Test-Path $caminho) { $edge = $caminho; break }
}
$pagina = 'file:///' + (Join-Path $destino 'index.html').Replace('\','/')
$ws = New-Object -ComObject WScript.Shell
foreach ($pasta in @([Environment]::GetFolderPath('Desktop'),
                     (Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs'))) {
    $atalho = $ws.CreateShortcut((Join-Path $pasta 'Halftone.lnk'))
    if ($edge) {
        $atalho.TargetPath = $edge
        $atalho.Arguments = "--app=$pagina --window-size=1360,860"
    } else {
        $atalho.TargetPath = Join-Path $destino 'index.html'
    }
    $atalho.WorkingDirectory = $destino
    $atalho.Description = 'Halftone - arte pronta pra impressao DTF'
    $atalho.Save()
}
Write-Host ''
Write-Host 'Halftone instalado!' -ForegroundColor Green
Write-Host 'Atalho criado na Area de Trabalho e no Menu Iniciar.'
Write-Host 'E so clicar duas vezes em "Halftone" pra abrir.'
Write-Host ''
Read-Host 'Aperte Enter pra fechar'
