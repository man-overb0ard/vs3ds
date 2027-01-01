<h1 align="center">Virtua Striker para New Nintendo 3DS</h1>
<p align="center"><strong>Dois minutos no relógio. Fichas infinitas.</strong></p>
<p align="center">
  <a href="#instalação">Instalação</a> ·
  <a href="#recursos">Recursos</a> ·
  <a href="#controles">Controles</a> ·
  <a href="#solução-de-problemas">Solução de problemas</a> ·
  <a href="README.md">English</a>
</p>
<p align="center"><img src="docs/vs3ds-1.3.png" width="900" alt="Virtua Striker em um New Nintendo 3DS no gramado de um estádio iluminado"></p>

O **vs3ds** traz o *Virtua Striker* original dos fliperamas da SEGA AM2 (Model 2B, Rev A) para a família New Nintendo 3DS. Escolha sua seleção, tente virar o jogo nos acréscimos e reveja o gol no replay.

> [**1.3 Final · Baixar builder e patch**](https://github.com/man-overb0ard/vs3ds/releases/tag/v1.3) · Você precisa da sua própria cópia do arcade Rev A.

## Recursos

- Código nativo para ARM11 gerado no seu computador e gráficos 3D pela PICA200.
- Partida na tela superior, com placar, relógio e radar na inferior. Aperte SELECT para reunir tudo em uma tela.
- Quatro dificuldades ao iniciar o jogo. Escolha Easy, Normal, Hard ou Coin Eater. Na primeira vez, a seleção começa em Normal.
- Fichas infinitas, pausa, replays dos gols e Goal Rush ao fim da partida.
- O jogo abre em widescreen no primeiro uso. ZL alterna para o formato original 4:3. As preferências da 1.2 são preservadas.
- Ajuste a profundidade com o controle deslizante de 3D no New Nintendo 3DS e XL. Abaixe até o fim para voltar ao 2D. No New Nintendo 2DS XL, o jogo roda em 2D.
- O estádio completo voltou, com os dois anéis de arquibancadas. Seleção de times, chaveamento e entrada de nome ganharam fundos em widescreen.

### Performance Mode durante a partida

Aperte **ZR** para ocultar as bandeiras e os mastros da torcida, as placas giratórias atrás dos dois gols e as torres de iluminação. Isso reduz a quantidade de geometria do estádio que o jogo processa. Os dois anéis da arquibancada, as quatro bandeirinhas de escanteio e as redes continuam no lugar.

Aperte **ZR** de novo para restaurar os detalhes sem reiniciar a partida. O modo começa desligado. Experimente com o 3D ou o widescreen ligado e use **X** para comparar a taxa de quadros. O ganho varia conforme a cena.

## Instalação

Você precisa de um **New Nintendo 3DS, New Nintendo 3DS XL ou New Nintendo 2DS XL** com custom firmware. Os modelos antigos ficam de fora.

No computador, use Windows x64, Linux ou macOS com [Docker](https://www.docker.com/products/docker-desktop/), internet e pelo menos 8 GB de memória disponíveis para o Docker. No Windows 11, se precisar habilitar o WSL, execute `wsl --install --no-distribution` no PowerShell como administrador e reinicie antes de instalar o Docker Desktop.

A compilação leva cerca de **15 a 30 minutos**, dependendo do computador. Na primeira execução, o download da imagem do Docker pode levar mais tempo.

1. Em [Releases](https://github.com/man-overb0ard/vs3ds/releases/tag/v1.3), baixe `vs3ds-builder-1.3.zip` e `vs3ds-1.3-final-release.patch`. Extraia o ZIP do builder.
2. Coloque sua cópia do arcade **Rev A** em `rom/vstriker.zip`. Mantenha esse ZIP fechado.
3. Coloque `vs3ds-1.3-final-release.patch` na pasta `patches/` do builder. Mantenha apenas um arquivo `.patch` ali.
4. Inicie o Docker. No Windows, dê dois cliques em `build.bat`. No Linux ou macOS, abra um terminal na pasta do projeto e execute `bash build.sh`.
5. Aguarde **DONE**. Copie as pastas `3ds` e `cias` que estão dentro de `sdcard/` para a raiz do cartão SD. Mescle as pastas existentes.
6. No console, instale `cias/vstriker.cia` com o FBI. Para o som funcionar, confira se existe `sdmc:/3ds/dspfirm.cdc`. Se faltar, use a opção de extrair o firmware DSP no menu Rosalina.

O ZIP do arcade fica no computador. O builder gera localmente o instalador e os dados para o cartão. Esses arquivos são de uso pessoal.

### Estrutura do cartão SD

**Mantenha as duas pastas `vstriker`, uma dentro da outra.** Os oito arquivos `.bin` ficam em `sdmc:/3ds/vstriker/vstriker/`. Copie o conteúdo de `sdcard/` para a raiz do cartão, sem criar uma pasta chamada `sdcard` nele.

```text
SD:/
|-- 3ds/
|   |-- dspfirm.cdc
|   `-- vstriker/
|       `-- vstriker/
|           |-- program.bin
|           |-- main_data.bin
|           |-- copro_tables.bin
|           |-- copro_data.bin
|           |-- polygons.bin
|           |-- textures.bin
|           |-- sound_program.bin
|           `-- samples.bin
`-- cias/
    `-- vstriker.cia
```

## Controles

| Botão | Ataque | Defesa | Bola no ar |
| --- | --- | --- | --- |
| Analógico ou direcional | Mover | Mover | Mover |
| A | Chute | — | Chute de primeira |
| B | Passe longo ou cruzamento | — | Cabeceio longo |
| Y | Passe curto | Carrinho | Cabeceio curto |

Escolha a dificuldade com **↑ / ↓** e confirme com **START**. Durante a partida, **START** pausa ou retoma, **SELECT** liga ou desliga a tela inferior e **HOME** fecha o jogo e salva a dificuldade confirmada, o modo widescreen, o Performance Mode, o contador de FPS e a preferência de tela inferior em `settings.txt`.

| Atalho | Função |
| --- | --- |
| **ZL** | Alterna entre 4:3 e widescreen durante a partida. |
| **ZR** | Liga ou desliga o Performance Mode durante a partida. |
| **X** | Mostra ou oculta a taxa de quadros. O número amarelo é atualizado a cada segundo. |
| **L + R** | Na seleção de times, aperte os dois juntos uma vez para desbloquear e selecionar o **F.C. SEGA**. |

O atalho executa o código do arcade. Ele aperta START em **Espanha → Inglaterra → Alemanha → Argentina** e seleciona o F.C. SEGA abaixo da Coreia. Aguarde cerca de um segundo até o cursor terminar o percurso.

## Solução de problemas

- **Docker não responde** — aguarde a inicialização do mecanismo do Docker. No Windows, verifique se está usando contêineres Linux.
- **Erro de patch** — confira se existe exatamente um arquivo `.patch` na pasta `patches/`.
- **Compilação parece parada** — algumas etapas passam vários minutos sem imprimir mensagens. Consulte o [guia do builder](docs/BUILD.md) para acompanhar o progresso.
- **Jogo instalado sem os dados** — confirme que os oito arquivos `.bin` estão em `sdmc:/3ds/vstriker/vstriker/`. A repetição do nome é intencional.

Para relatar um problema, informe o modelo do console, a versão do patch e como reproduzir o erro. Evite anexar ROMs, arquivos gerados ou dados pessoais.

## Créditos e aviso legal

Direção, design e testes no console por **João Boccoli**, com programação assistida por ChatGPT, Codex e Claude. Veja os [créditos completos](README.md#credits), a [licença da base](docs/licenses/LICENSE) e os [avisos de terceiros](docs/licenses/THIRD_PARTY.md).

Projeto independente de fãs, sem vínculo com a SEGA ou a Nintendo. O jogo e as marcas pertencem aos respectivos titulares. O repositório não distribui a ROM, a CIA pronta nem os dados extraídos do jogo.
