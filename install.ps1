# Yu-Gi-Oh! Crônicas das Eras - instalador de um comando
# Abra o PowerShell COMO ADMINISTRADOR e rode:
#   irm https://raw.githubusercontent.com/CarlosAraujo7/yugioh-cronicas-das-eras/main/install.ps1 | iex
# Opções (antes do comando, na mesma linha):
#   $sala = "convidado"     entrar na Sala de Duelo de um amigo  (ou "anfitriao" = hospedar, "nenhuma" = só o modo solo)
#   $ip   = "26.x.x.x"      o IP do anfitrião (IP do Radmin VPN) ao entrar
#   $radmin = $false        não instalar o Radmin VPN
# Exemplo: $sala="convidado"; $ip="26.12.34.56"; irm https://raw.githubusercontent.com/CarlosAraujo7/yugioh-cronicas-das-eras/main/install.ps1 | iex
$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$ModBase = "https://github.com/CarlosAraujo7/yugioh-cronicas-das-eras/releases/latest/download"
$ModZip = "CronicasDasEras.zip"
$YgoMasterUrl = "https://github.com/pixeltris/YgoMaster/releases/download/v1.81/YgoMaster-v1.81.zip"
function Say([string]$pt, [string]$color = "Gray") { Write-Host $pt -ForegroundColor $color }
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

Write-Host ""
Say "=== Yu-Gi-Oh! Crônicas das Eras - instalador ===" "Cyan"

# ---------- 1. Master Duel (Steam, free) ----------
$game = $null
foreach ($k in "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Steam App 1449850",
               "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Steam App 1449850") {
    $p = (Get-ItemProperty $k -ErrorAction SilentlyContinue).InstallLocation
    if ($p -and (Test-Path (Join-Path $p "masterduel.exe"))) { $game = $p; break }
}
if (-not $game) {
    $steam = (Get-ItemProperty "HKCU:\Software\Valve\Steam" -ErrorAction SilentlyContinue).SteamPath
    $libs = @()
    if ($steam) {
        $libs += $steam
        $vdf = Join-Path $steam "steamapps\libraryfolders.vdf"
        if (Test-Path $vdf) { $libs += (Select-String -Path $vdf -Pattern '"path"\s+"([^"]+)"').Matches | ForEach-Object { $_.Groups[1].Value -replace '\\\\', '\' } }
    }
    $libs += "C:\Program Files (x86)\Steam"
    foreach ($l in $libs) {
        $p = Join-Path $l "steamapps\common\Yu-Gi-Oh!  Master Duel"
        if (Test-Path (Join-Path $p "masterduel.exe")) { $game = $p; break }
    }
}
if (-not $game) {
    Say "O Master Duel não foi encontrado. A Steam vai abrir a página para instalar (o jogo é gratuito)." "Yellow"
    Say "Instale, abra UMA vez pela Steam (até a tela de título), feche e rode este comando de novo." "Yellow"
    try { Start-Process "steam://install/1449850" } catch { Start-Process "https://store.steampowered.com/app/1449850/" }
    return
}
Say "Master Duel: $game"

if (Get-Process masterduel, YgoMaster, YgoMasterClient -ErrorAction SilentlyContinue) {
    Say "Feche o Master Duel / YgoMaster e rode de novo." "Red"; return
}

$ym = Join-Path $game "YgoMaster"
$tmp = Join-Path $env:TEMP "CronicasDasErasInstalador"
New-Item -ItemType Directory -Force $tmp, $ym | Out-Null

function Download([string]$url, [string]$out) {
    $curl = Get-Command curl.exe -ErrorAction SilentlyContinue
    if ($curl) { & curl.exe -L --fail --retry 3 -o $out $url; if ($LASTEXITCODE -ne 0) { throw "download failed: $url" } }
    else { Invoke-WebRequest $url -OutFile $out }
}
function Unzip([string]$zip, [string]$dest) {
    $tar = Get-Command tar.exe -ErrorAction SilentlyContinue
    if ($tar) { & tar.exe -xf $zip -C $dest; if ($LASTEXITCODE -eq 0) { return } }
    Expand-Archive $zip $dest -Force
}

# ---------- 2. YgoMaster 1.81 (only if missing) ----------
if (-not (Test-Path (Join-Path $ym "YgoMasterClient.exe"))) {
    Say "Baixando o YgoMaster 1.81..."
    Download $YgoMasterUrl "$tmp\YgoMaster.zip"
    New-Item -ItemType Directory -Force "$tmp\ym" | Out-Null
    Unzip "$tmp\YgoMaster.zip" "$tmp\ym"
    $src = (Get-ChildItem "$tmp\ym" -Recurse -Filter YgoMasterClient.exe | Select-Object -First 1).DirectoryName
    Copy-Item "$src\*" $ym -Recurse -Force
}
foreach ($e in "YgoMaster.exe", "YgoMasterClient.exe") {
    if ((Test-Path "$ym\$e") -and -not (Test-Path "$ym\$e.original")) { Copy-Item "$ym\$e" "$ym\$e.original" }
}

# ---------- 3. The mod ----------
Say "Baixando as Crônicas das Eras (vários GB em partes; demora um pouco)..."
$parts = @()
for ($i = 1; $i -le 20; $i++) {
    $nome = "{0}.{1:D3}" -f $ModZip, $i
    $out = Join-Path $tmp $nome
    & curl.exe -L --fail --retry 3 -s -o $out "$ModBase/$nome"
    if ($LASTEXITCODE -ne 0) { Remove-Item $out -ErrorAction SilentlyContinue; break }
    Say "  parte $i baixada"
    $parts += $out
}
if ($parts.Count -eq 0) { Download "$ModBase/$ModZip" "$tmp\$ModZip" }
else {
    Say "Juntando as partes..."
    $dst = [IO.File]::Create("$tmp\$ModZip")
    foreach ($p in $parts) { $src = [IO.File]::OpenRead($p); $src.CopyTo($dst); $src.Close(); Remove-Item $p }
    $dst.Close()
}
Say "Extraindo (alguns minutos)..."
Unzip "$tmp\$ModZip" $ym
Remove-Item "$tmp\$ModZip", "$tmp\YgoMaster.zip" -ErrorAction SilentlyContinue
Remove-Item "$tmp\ym" -Recurse -Force -ErrorAction SilentlyContinue

# ---------- 4. Shortcuts ----------
$o = [char]0x00F4   # "ô" (o arquivo pode ser lido com outra codificação pelo irm)
$launcher = "Jogar - Yu-Gi-Oh! Cr${o}nicas das Eras.cmd"
$name = "Yu-Gi-Oh! Cr${o}nicas das Eras"
$desk = [Environment]::GetFolderPath("Desktop")
$sh = New-Object -ComObject WScript.Shell
$lnk = $sh.CreateShortcut((Join-Path $desk "$name.lnk"))
$lnk.TargetPath = Join-Path $ym $launcher; $lnk.WorkingDirectory = $ym; $lnk.IconLocation = Join-Path $game "masterduel.exe"; $lnk.Save()
$lnk = $sh.CreateShortcut((Join-Path $desk ("Sala de Duelo - Configurar" + ".lnk")))
$lnk.TargetPath = Join-Path $ym "Sala de Duelo - Configurar.cmd"; $lnk.WorkingDirectory = $ym; $lnk.Save()
Say "Instalado. Atalhos na área de trabalho: '$name' e 'Sala de Duelo - Configurar'." "Green"

# ---------- 5. Multiplayer (optional): Radmin VPN + Duel Room ----------
if (-not $sala) {
    Write-Host ""
    Say "Quer duelar com um amigo pela internet agora?" "Cyan"
    Say "  1) ENTRAR na sala de um amigo (você precisa do IP do Radmin VPN dele)"
    Say "  2) HOSPEDAR a sala neste PC"
    Say "  0) Não, só o modo solo (dá para configurar depois pelo atalho 'Sala de Duelo - Configurar')"
    $op = Read-Host "Escolha"
    $sala = if ($op -eq "1") { "convidado" } elseif ($op -eq "2") { "anfitriao" } else { "nenhuma" }
}
if ($sala -eq "convidado" -or $sala -eq "anfitriao") {
    if ($radmin -ne $false -and -not (Test-Path "${env:ProgramFiles(x86)}\Radmin VPN\RvRvpnGui.exe") -and -not (Test-Path "$env:ProgramFiles\Radmin VPN\RvRvpnGui.exe")) {
        Say "Instalando o Radmin VPN (rede virtual gratuita)..."
        $wg = Get-Command winget.exe -ErrorAction SilentlyContinue
        $ok = $false
        if ($wg) { & winget.exe install --id Famatech.RadminVPN -e --silent --accept-package-agreements --accept-source-agreements; $ok = ($LASTEXITCODE -eq 0) }
        if (-not $ok) {
            Say "Não consegui instalar sozinho: baixe em https://www.radmin-vpn.com/ (a página vai abrir)." "Yellow"
            Start-Process "https://www.radmin-vpn.com/"
        }
    }
    $data = Join-Path $ym "DataTF1"
    $utf8 = New-Object System.Text.UTF8Encoding($false)
    function Token([string]$tipo) {
        $f = Join-Path $data "SalaToken_$tipo.txt"
        if (Test-Path $f) { return (Get-Content $f -TotalCount 1).Trim() }
        $t = "$tipo-" + [guid]::NewGuid().ToString('N').Substring(0, 12)
        [System.IO.File]::WriteAllText($f, $t, $utf8); return $t
    }
    if ($sala -eq "anfitriao") {
        if ($isAdmin) {
            $url = "http://*:4989/"
            if (-not ((netsh http show urlacl url=$url) -match [regex]::Escape($url))) { netsh http add urlacl url=$url sddl="D:(A;;GX;;;WD)" | Out-Null }
            foreach ($p in 4989, 4988) {
                $n = "Cronicas das Eras - Sala de Duelo ($p)"
                if (-not (Get-NetFirewallRule -DisplayName $n -ErrorAction SilentlyContinue)) { New-NetFirewallRule -DisplayName $n -Direction Inbound -Protocol TCP -LocalPort $p -Action Allow -Profile Any | Out-Null }
            }
            $obj = [ordered]@{ modo = 'anfitriao'; token = (Token 'anfitriao'); rede = $true; cartas_convidados = $true }
            [System.IO.File]::WriteAllText((Join-Path $data "Sala.json"), ($obj | ConvertTo-Json), $utf8)
            Say "Este PC agora é o ANFITRIÃO. Passe aos amigos o seu IP do Radmin VPN (começa com 26.):" "Green"
            Get-NetIPAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue | Where-Object { $_.IPAddress -notlike '127.*' -and $_.IPAddress -notlike '169.254.*' } | ForEach-Object { Write-Host ('  {0,-16} ({1})' -f $_.IPAddress, $_.InterfaceAlias) }
        } else {
            Say "Hospedar precisa do PowerShell como ADMINISTRADOR (para liberar a porta). Use o atalho 'Sala de Duelo - Configurar', opção 1." "Yellow"
        }
    } else {
        if (-not $ip) { $ip = (Read-Host "IP do anfitrião (Radmin VPN, ex. 26.x.x.x; Enter = configurar depois)").Trim() }
        if ($ip) {
            $obj = [ordered]@{ modo = 'convidado'; token = (Token 'convidado'); ip = $ip }
            [System.IO.File]::WriteAllText((Join-Path $data "Sala.json"), ($obj | ConvertTo-Json), $utf8)
            Say "Pronto: você é CONVIDADO na sala de $ip. O anfitrião precisa estar com o jogo aberto antes de você abrir o seu." "Green"
        }
    }
    Write-Host ""
    Say "Radmin VPN: abra, clique em 'Rede > Entrar em uma rede existente' (o anfitrião usa 'Criar nova rede') e digite o mesmo nome e senha da rede." "Cyan"
}

Write-Host ""
Say "Abrindo o jogo..."
Start-Process (Join-Path $ym $launcher) -WorkingDirectory $ym
