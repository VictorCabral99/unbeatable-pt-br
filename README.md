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

A pasta `UNBEATABLE_Data/` deste repositório espelha a pasta `UNBEATABLE_Data/` do jogo. São só estes 4 arquivos, que substituem os originais:

| Arquivo | Destino (dentro de `UNBEATABLE_Data/`) | O que faz |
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

Não tem instalador nem script: é só copiar e substituir os arquivos.

1. Feche o jogo.
2. Faça backup dos 4 arquivos originais (os caminhos estão na tabela acima) — é a sua forma de voltar ao inglês depois.
3. Baixe o zip da última release e extraia.
4. Copie a pasta `UNBEATABLE_Data` que veio no zip para a pasta do jogo (a que já contém a `UNBEATABLE_Data` original, por exemplo `.../UnbeatablejDJPO/`) e confirme **substituir os arquivos**. Os outros arquivos do jogo não são tocados.
   - **Windows (Heroic / Epic):** costuma ficar em `...\UnbeatablejDJPO\` (ex.: `D:\Heroic\UnbeatablejDJPO\`).
   - **Steam Deck / Linux (Heroic, jogo via Proton):** faça no modo Desktop (Dolphin), na mesma pasta do jogo no SD/SSD.
   - **Alternativa:** copie as pastas `StreamingAssets` e `Managed` do zip para dentro da `UNBEATABLE_Data` do jogo, substituindo os 3 arquivos que já existem lá.
5. Abra o jogo. O idioma já aparece como **Português** no seletor.

### Voltar ao inglês (desinstalar)

- Copie de volta os 4 arquivos originais do seu backup, ou
- No Heroic/launcher, use **Verificar arquivos** (Verify files) para restaurar os arquivos do jogo.

### Se o jogo atualizar

Se a tradução sumir depois de uma atualização, copie os arquivos de novo. Se o jogo mudar o formato dos arquivos (MD5 diferente do da tabela), a tradução pode não funcionar nesse build novo até sair uma versão atualizada. Os MD5 da tabela servem para conferir se o seu build é o mesmo (2.6.1-rc-1).

## Como foi feito

- Base: tradução PT-BR da PKG Traduções (`UNBEATABLE PC Steam PKG`), usada só como referência de texto.
- As tabelas foram extraídas/regravadas com UnityPy (Unity 6000.3.6f1, Addressables 2.8.0); o `catalog.bin` foi ajustado com o CRC32 e o tamanho do stream descompactado dos novos bundles.
- O `Assembly-CSharp.dll` foi patchado com dnlib (só os 4 literais `on`/`off` em `OptionHorizontalToggle::UpdateTexts` e `Arcade.UI.Options.OptionHorizontalSelector::UpdateTexts`).
- Testado no Windows (Heroic/legendary): setup, dificuldade, acessibilidade, calibração e tutorial do ritmo aparecem em PT-BR.

## Créditos e aviso

- Texto base das tabelas: **PKG Traduções** (tradução PT-BR do UNBEATABLE para PC).
- Entradas adicionais, correções e empacotamento: **VictorCabral99**.
- Projeto de fã, sem fins comerciais. Não contém o jogo; os arquivos são assets de localização modificados do build 2.6.1-rc-1 e exigem uma cópia original do jogo. Se o autor/publisher pedir, o repositório sai do ar.
- Achou uma frase sem sentido ou quebrada? Abra uma issue com a tela e o texto.
