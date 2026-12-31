# UNBEATABLE — Tradução PT-BR (interface, menus e textos de UI)

Tradução parcial para **UNBEATABLE** (build Epic / legendary **2.6.1-rc-1**), feita a partir da tradução PT-BR da **PKG Traduções** como base e completada com as entradas que faltavam.

> **Importante — o que NÃO é traduzido:** os diálogos da história (roteiro em Yarn Spinner, ~29.400 falas dentro do `resources.assets`) continuam em inglês, assim como vídeos e textos embutidos em imagens. Os diálogos da TV/música do prólogo fazem parte desse roteiro e também ficam em inglês. A tradução da PKG também nunca cobriu essa parte.

## O que a tradução cobre

| Camada | Situação |
|---|---|
| Menus, tela de setup, opções, acessibilidade, prompts de tutorial | PT-BR |
| Conquistas / Arcade, notificações, nomes de falantes, gatilhos, legendas de tabela | PT-BR |
| Nome do idioma no seletor | "Português" (aparece já selecionado) |
| Toggles ON/OFF (corrigidos no `Assembly-CSharp.dll`) | SIM / NÃO |
| Diálogos da história (Yarn, 4 blocos no `resources.assets`) | **inglês (sem tradução)** |
| Vídeos e texturas | inglês |

Tabelas do Unity Localization: **1.982 entradas** em 8 tabelas (Arcade 716, Triggers 453, Interface 258, Speakers 185, Notifications 184, Options 95, Subtitles 90, Environment 1).

- 1.561 vindas da base da PKG Traduções
- 395 traduzidas em cima da base (Interface 117, Arcade 124, Triggers 119, Speakers 20, Options 8, Notifications 5, Subtitles 2)
- 2 ajustadas (Options: "AUTOMÁTICO" / "AFASTAR")
- 26 entradas que já são vazias no original permanecem vazias

## Arquivos do patch

Todos trocam arquivos dentro de `UNBEATABLE_Data/`:

| Arquivo | Destino | O que faz |
|---|---|---|
| `catalog.bin` | `StreamingAssets/aa/catalog.bin` | Ajusta o CRC/tamanho dos bundles reempacotados (o Addressables confere isso ao carregar) |
| `localization-string-tables-english_assets_all.bundle` | `StreamingAssets/aa/StandaloneWindows64/` | Tabelas de texto em PT-BR (o jogo usa a tabela "english" com o locale renomeado) |
| `localization-locales_assets_all.bundle` | `StreamingAssets/aa/StandaloneWindows64/` | Renomeia o locale `English (en)` para `Português` |
| `Assembly-CSharp.dll` | `Managed/` | Troca os literais `on`/`off` dos toggles por `SIM`/`NÃO` na função `UpdateTexts` |

MD5 esperado (build 2.6.1-rc-1):

| Arquivo | Original | Patchado |
|---|---|---|
| `catalog.bin` | `f8a74c5b79f0a665ccc48b96ba56055d` | `942b0c925b91f830422c661e06f2d4b1` |
| `localization-string-tables-english_assets_all.bundle` | `2f528f73564b51a1ce38b99f12073fc0` | `7957aa8eeee084a08a75f6262c76acc2` |
| `localization-locales_assets_all.bundle` | `c823e48d34288b3a1e6d5de66c1fb223` | `660404a6d024b22ad2617a3a712c922d` |
| `Assembly-CSharp.dll` | `9024c4679f7855e553bf62ea83d28e8a` | `34ae05bc1f8bf07d82d6c20c81cda61c` |

## Instalação

Feche o jogo antes. O instalador confere o MD5 dos arquivos atuais, faz backup dos originais em `UNBEATABLE_ptbr_backup/` (ao lado de `UNBEATABLE_Data/`) e só troca o que bate com o build esperado.

### Steam Deck / Linux (Heroic / jogo via Proton)

```bash
chmod +x install.sh
./install.sh
```

O script procura a pasta `UNBEATABLE_Data` sozinho. Se não achar (o Deck usa `/run/media/...`), passe o caminho:

```bash
./install.sh "/run/media/deck/SD Deck/Games/UnbeatablejDJPO/UNBEATABLE_Data"
```

### Windows

```bat
install.bat
```

ou

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1
```

Se a detecção automática não achar:

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1 -DataDir "D:\Heroic\UnbeatablejDJPO\UNBEATABLE_Data"
```

### Manual

Copie os 4 arquivos de `files/` para os destinos da tabela acima, dentro de `UNBEATABLE_Data/` (faça backup dos originais antes).

### Desinstalar

```bash
./install.sh --restore                       # Linux / Deck
powershell -File install.ps1 -Restore        # Windows
```

ou, se preferir, copie de volta o conteúdo de `UNBEATABLE_ptbr_backup/`.

### Se o jogo atualizar

Se um arquivo atual não bater com o MD5 esperado, o instalador mantém o arquivo como está e avisa. Para forçar: `--force` (Linux) / `-Force` (Windows). Atualizações do jogo podem quebrar a lista de traduções; nesse caso, use "Verify files" do Heroic e reinstale o patch, ou aguarde uma versão compatível.

## Como foi feito

- Base: tradução PT-BR da PKG Traduções (`UNBEATABLE PC Steam PKG`), usada só como referência de texto.
- As tabelas foram extraídas/regravadas com UnityPy (Unity 6000.3.6f1, Addressables 2.8.0); o `catalog.bin` foi ajustado com o CRC32 e o tamanho do stream descompactado dos novos bundles.
- O `Assembly-CSharp.dll` foi patchado com dnlib (só os 4 literais `on`/`off` em `OptionHorizontalToggle::UpdateTexts` e `Arcade.UI.Options.OptionHorizontalSelector::UpdateTexts`).
- Testado no Windows (Heroic/legendary): setup, dificuldade, acessibilidade, calibração e tutorial do ritmo aparecem em PT-BR.

## Créditos e aviso

- Texto base das tabelas: **PKG Traduções** (tradução PT-BR do UNBEATABLE para PC).
- Entradas adicionais, correções, reempacotamento e instaladores: **VictorCabral99**.
- Projeto de fã, sem fins comerciais. Não contém o jogo; os arquivos são assets de localização modificados do build 2.6.1-rc-1 e exigem uma cópia original do jogo. Se o autor/publisher pedir, o repositório sai do ar.
- Achou uma frase sem sentido ou quebrada? Abra uma issue com a tela e o texto.
