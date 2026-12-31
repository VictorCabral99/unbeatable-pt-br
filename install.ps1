param([string]$DataDir, [switch]$Restore, [switch]$Force)
$ErrorActionPreference = 'Stop'
$src = Join-Path $PSScriptRoot 'files'

$files = @(
  @{ Name = 'catalog.bin'; Rel = 'StreamingAssets\aa\catalog.bin'; Orig = 'f8a74c5b79f0a665ccc48b96ba56055d'; Patched = '942b0c925b91f830422c661e06f2d4b1' },
  @{ Name = 'localization-string-tables-english_assets_all.bundle'; Rel = 'StreamingAssets\aa\StandaloneWindows64\localization-string-tables-english_assets_all.bundle'; Orig = '2f528f73564b51a1ce38b99f12073fc0'; Patched = '7957aa8eeee084a08a75f6262c76acc2' },
  @{ Name = 'localization-locales_assets_all.bundle'; Rel = 'StreamingAssets\aa\StandaloneWindows64\localization-locales_assets_all.bundle'; Orig = 'c823e48d34288b3a1e6d5de66c1fb223'; Patched = '660404a6d024b22ad2617a3a712c922d' },
  @{ Name = 'Assembly-CSharp.dll'; Rel = 'Managed\Assembly-CSharp.dll'; Orig = '9024c4679f7855e553bf62ea83d28e8a'; Patched = '34ae05bc1f8bf07d82d6c20c81cda61c' }
)

function Get-Md5([string]$p) { (Get-FileHash -Algorithm MD5 -LiteralPath $p).Hash.ToLowerInvariant() }

function Find-DataDir {
  $roots = @(
    "$env:USERPROFILE\Games", "$env:LOCALAPPDATA\Heroic", "$env:APPDATA\heroic", "$env:ProgramFiles\Heroic",
    'D:\Heroic', 'C:\Heroic', 'D:\Heroic Games Launcher', 'C:\Heroic Games Launcher',
    'D:\Games', 'C:\Games', "$env:USERPROFILE\Heroic"
  )
  foreach ($r in $roots) {
    if (Test-Path -LiteralPath $r) {
      $hit = Get-ChildItem -LiteralPath $r -Directory -Recurse -Depth 3 -Filter 'UNBEATABLE_Data' -ErrorAction SilentlyContinue |
        Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName 'StreamingAssets\aa\catalog.bin') } | Select-Object -First 1
      if ($hit) { return $hit.FullName }
    }
  }
  return $null
}

if (-not $DataDir) { $DataDir = Find-DataDir }
if (-not $DataDir -or -not (Test-Path -LiteralPath (Join-Path $DataDir 'StreamingAssets\aa\catalog.bin'))) {
  Write-Host 'Pasta UNBEATABLE_Data nao encontrada. Passe o caminho:'
  Write-Host '  .\install.ps1 -DataDir "D:\Heroic\UnbeatablejDJPO\UNBEATABLE_Data"'
  exit 1
}
$DataDir = $DataDir.TrimEnd('\')
$backup = Join-Path (Split-Path -Parent $DataDir) 'UNBEATABLE_ptbr_backup'

if ($Restore) {
  $n = 0
  foreach ($f in $files) {
    $b = Join-Path $backup $f.Name
    if (Test-Path -LiteralPath $b) {
      Copy-Item -LiteralPath $b -Destination (Join-Path $DataDir $f.Rel) -Force
      Write-Host ("restaurado: " + $f.Rel)
      $n++
    }
  }
  if ($n -gt 0) { Write-Host "Pronto: $n arquivo(s) original(is) de volta." } else { Write-Host "Nenhum backup em $backup" }
  exit 0
}

if (Get-Process -Name 'UNBEATABLE' -ErrorAction SilentlyContinue) {
  Write-Host 'Feche o jogo antes de instalar (UNBEATABLE.exe esta rodando).'
  exit 1
}

$applied = 0; $skipped = 0
foreach ($f in $files) {
  $dst = Join-Path $DataDir $f.Rel
  if (-not (Test-Path -LiteralPath $dst)) { Write-Host ("ERRO: nao existe " + $dst); exit 1 }
  $cur = Get-Md5 $dst
  if ($cur -eq $f.Patched) { Write-Host ("ja instalado: " + $f.Rel); $skipped++; continue }
  if ($cur -ne $f.Orig -and -not $Force) {
    Write-Host ("AVISO: " + $f.Rel + " nao e a versao esperada do build 2.6.1-rc-1 (md5 " + $cur + ") - arquivo mantido como esta.")
    Write-Host '       Use -Force para aplicar mesmo assim.'
    continue
  }
  New-Item -ItemType Directory -Force -Path $backup | Out-Null
  $bk = Join-Path $backup $f.Name
  if (-not (Test-Path -LiteralPath $bk)) { Copy-Item -LiteralPath $dst -Destination $bk }
  Copy-Item -LiteralPath (Join-Path $src $f.Name) -Destination $dst -Force
  Write-Host ("aplicado: " + $f.Rel)
  $applied++
}

Write-Host ''
Write-Host ("Instalacao concluida ($applied aplicado(s), $skipped ja estava(m) instalado(s)).")
Write-Host ("Backup dos originais em: " + $backup)
Write-Host 'Desinstalar: .\install.ps1 -Restore'
