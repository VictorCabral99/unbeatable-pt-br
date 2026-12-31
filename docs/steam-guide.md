# Tradução PT-BR (interface, menus e textos de UI) — como instalar

Texto pronto para colar na seção **Guias** da comunidade Steam do UNBEATABLE.
(O editor da Steam aceita o texto direto; links e imagens use os botões dele.)

---

**Título:** Tradução PT-BR — interface, menus e textos de UI (Heroic/Epic 2.6.1-rc-1)

**Descrição curta:** Tradução não oficial em português do Brasil para os menus, opções, acessibilidade, conquistas, notificações e prompts do jogo. Os diálogos da história continuam em inglês.

---

## Sobre

Tradução **não oficial** (feita por fã) para **UNBEATABLE** (build Epic/legendary **2.6.1-rc-1**, rodando pelo Heroic ou via Proton no Steam Deck).

O que fica em **PT-BR**:
- Menus, tela de setup, opções, acessibilidade
- Conquistas/Arcade, notificações, nomes de falantes
- Prompts de tutorial e textos de interface (1.982 entradas nas 8 tabelas do jogo)
- Nome do idioma no seletor: **Português**
- Toggles ON/OFF viram **SIM/NÃO**

O que **NÃO** é traduzido:
- **Diálogos da história** (roteiro em Yarn, ~29.400 falas) seguem em inglês — incluindo os diálogos da TV no prólogo
- Vídeos e textos embutidos em imagens

Créditos: texto base das tabelas da tradução **PKG Traduções**; entradas que faltavam, correções e empacotamento por **VictorCabral99**.

## Download

Baixe o zip na última release:
**https://github.com/VictorCabral99/unbeatable-pt-br/releases/latest**
(nome do arquivo: `unbeatable-pt-br-v1.0.0.zip`, ~1 MB)

## Windows (Heroic / Epic)

1. Feche o UNBEATABLE.
2. Extraia o zip em qualquer pasta.
3. Clique com o botão direito em **`install.bat`** → **Executar como administrador**
   (ou, no PowerShell dentro da pasta extraída: `powershell -ExecutionPolicy Bypass -File install.ps1`)
4. Se o instalador não achar o jogo sozinho, passe a pasta `UNBEATABLE_Data`:
   `powershell -ExecutionPolicy Bypass -File install.ps1 -DataDir "D:\Heroic\UnbeatablejDJPO\UNBEATABLE_Data"`
5. Abra o jogo. O idioma já aparece como **Português** no seletor.

## Steam Deck (Heroic, jogo via Proton)

1. Feche o UNBEATABLE.
2. Extraia o zip (no modo Desktop).
3. Abra o terminal na pasta extraída e rode:

```bash
chmod +x install.sh
./install.sh
```

Se não achar o jogo sozinho (o Deck usa `/run/media/...`), passe o caminho:

```bash
./install.sh "/run/media/deck/SD Deck/Games/UnbeatablejDJPO/UNBEATABLE_Data"
```

4. Abra o jogo. O idioma já aparece como **Português**.

## Voltar ao inglês (desinstalar)

- Linux/Deck: `./install.sh --restore`
- Windows: `powershell -ExecutionPolicy Bypass -File install.ps1 -Restore`

Os originais também ficam guardados em `UNBEATABLE_ptbr_backup/` (ao lado de `UNBEATABLE_Data/`). Na dúvida, "Verificar arquivos" no Heroic/launcher restaura os arquivos do jogo.

## Problemas comuns

| O que aconteceu | O que fazer |
|---|---|
| Continua em inglês | Veja se o instalador aplicou os 4 arquivos (ele mostra "aplicado: ..."). Se mostrou "AVISO: ... nao e a versao esperada", seu build é diferente do 2.6.1-rc-1 e o patch não foi aplicado (não force em build diferente). |
| O jogo não abre depois do patch | Use `--restore` / `-Restore` para voltar aos originais; depois abra uma issue com a versão do jogo. |
| O jogo atualizou | Rode o instalador de novo: ele detecta arquivos alterados e não mexe no que não bater. Se a atualização mudou os arquivos, será preciso uma versão nova do patch. |
| Diálogos em inglês | Esperado: só interface/menus/tutoriais foram traduzidos. |
| Achou uma frase estranha | Abra uma issue em https://github.com/VictorCabral99/unbeatable-pt-br/issues com o texto e onde apareceu (ou comente no guia). |

## Observações

- O patch foi feito e testado no build **Epic/legendary 2.6.1-rc-1**. O instalador confere o MD5 dos arquivos antes de trocar; se o seu build (por exemplo, o da Steam) tiver arquivos diferentes, ele avisa e **não** aplica.
- Projeto de fã, sem fins comerciais. Não contém o jogo: são apenas 4 arquivos de localização modificados (`catalog.bin`, dois bundles de localização e `Assembly-CSharp.dll`) que exigem uma cópia original do jogo.
- Prints: a tela de setup, acessibilidade, calibração e tutorial do ritmo aparecem em PT-BR. (Inserir 2–3 prints do jogo aqui antes de publicar.)
