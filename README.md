# Yu-Gi-Oh! Crônicas das Eras

Uma campanha de história completa, em **português do Brasil**, para o **Yu-Gi-Oh! Master Duel** jogado offline com o [YgoMaster](https://github.com/pixeltris/YgoMaster).
Do Duel Monsters ao SEVENS: as sagas do anime, as histórias dos jogos (Tag Force, World Championship, World Duel Carnival), as histórias dos arquétipos do Master Duel, o mangá, duelos em dupla, roguelike, circuito competitivo, jogos de tabuleiro e muito mais, com diálogo antes e depois de cada duelo.

Feito para o **Master Duel 2.9.0** com o **YgoMaster 1.81**.

![Tela inicial](prints/01_inicio.jpg)

## Instalar com um comando

1. Instale o **Yu-Gi-Oh! Master Duel** pela Steam (é gratuito) e abra uma vez até a tela de título. Feche.
2. Abra o menu Iniciar, digite **PowerShell**, clique com o botão direito em **Windows PowerShell** e escolha **Executar como administrador**.
3. Cole esta linha e aperte Enter:

```powershell
irm https://raw.githubusercontent.com/CarlosAraujo7/yugioh-cronicas-das-eras/main/install.ps1 | iex
```

O instalador acha o jogo, instala o YgoMaster 1.81 se você ainda não tiver (guardando os originais como `.original`), baixa o mod (vem em partes, ele junta sozinho), cria o atalho **Yu-Gi-Oh! Crônicas das Eras** na área de trabalho, pergunta se você quer duelar com um amigo pela internet e abre o jogo. Dá para ler o script antes de rodar: [install.ps1](install.ps1).

**Sempre abra o jogo pelo atalho.** Pela Steam ele entra no modo online oficial, sem a campanha.

<details>
<summary>Instalação manual</summary>

1. Baixe o [YgoMaster 1.81](https://github.com/pixeltris/YgoMaster/releases/tag/v1.81) e coloque a pasta `YgoMaster` dentro da pasta do Master Duel (`...\steamapps\common\Yu-Gi-Oh!  Master Duel\YgoMaster`).
2. Baixe todas as partes `CronicasDasEras.zip.001`, `.002`... da [página de downloads](https://github.com/CarlosAraujo7/yugioh-cronicas-das-eras/releases/latest) e junte num zip só. No PowerShell, na pasta dos arquivos:
   `cmd /c copy /b CronicasDasEras.zip.001+CronicasDasEras.zip.002+CronicasDasEras.zip.003 CronicasDasEras.zip`
   (ponha todas as partes que existirem).
3. Extraia o `CronicasDasEras.zip` **dentro da pasta `YgoMaster`**, substituindo os arquivos.
4. Abra `Jogar - Yu-Gi-Oh! Crônicas das Eras.cmd`.

</details>

## O que tem

### O portal das Crônicas

A tela do Solo virou um portal com tudo o que o mod tem: **Progresso das eras**, **Duelos diários** e "Continuar de onde parou" no topo, e embaixo uma grade com 16 blocos, com rolagem pela roda do mouse.

![Portal](prints/02_portal.jpg)

![Blocos](prints/03_blocos1.jpg)

![Mais blocos](prints/04_blocos2.jpg)

![Últimos blocos](prints/05_blocos3.jpg)

### Histórias do anime

Todos os duelos de história do anime, saga por saga, do Reino dos Duelistas ao fim do SEVENS: Duel Monsters, GX, 5D's, ZEXAL, ARC-V, VRAINS e SEVENS (com regras de Duelo Rush). Você joga no lugar de quem duelou no episódio, com o deck que ele usou no anime, contra o deck do rival no anime. Cada era tem também uma história própria no estilo do Tag Force.

![Séries](prints/09_historias_anime.jpg)

![Sagas](prints/10_portoes.jpg)

Cada capítulo do mapa mostra o rosto de quem você vai enfrentar; os que ainda estão bloqueados ficam escuros.

![Mapa](prints/11_mapa.jpg)

![Capítulo](prints/12_capitulo.jpg)

### Cenas com diálogo

Todo duelo tem cena antes e depois, escrita à mão, com a turma conversando, troca de cenário e o que acontece no episódio. O final muda se você vence, perde ou desiste, e as falas mudam conforme o número de tentativas.

![Narração](prints/13_cena_narrador.jpg)

![Diálogo](prints/14_cena_dialogo.jpg)

Os textos do duelo também estão em português (fases, turnos, PV).

![Duelo](prints/15_duelo.jpg)

### Histórias dos arquétipos (Master Duel)

As histórias do Solo do próprio Master Duel recontadas com diálogo, e muitas que o jogo não tem: Albaz e Ecclesia, Visas Starfrost, Despojos Pecaminosos, Duel Terminal, Guerra da magia, Deuses lendários, Contos clássicos, OCG Structures, arquétipos recentes (Maliss, Ryzeal, Mitsurugi, Mikanko, Yummy, Dracotail) e mais. Os monstros são os personagens.

![Arquétipos](prints/16_arquetipos.jpg)

![Capítulo de arquétipo](prints/17_arquetipo_capitulo.jpg)

![Cena de arquétipo](prints/18_arquetipo_cena.jpg)

### "E se..." (vilões no comando)

Nove rotas em que o vilão vence: e se Marik vencesse a Batalha da Cidade? E se Z-ONE salvasse o futuro? E se Zarc ficasse completo? Cada rota em dois estilos: com os decks do anime ou com decks modernos de torneio.

![E se](prints/19_ese.jpg)

### Histórias do mangá

Os duelos que só existem no mangá (Yu-Gi-Oh! R, GX, 5D's, ZEXAL, ARC-V), com cenas em preto e branco.

![Mangá](prints/20_manga.jpg)

![Mapa do mangá](prints/21_manga_mapa.jpg)

### Tag Force, World Championship e WDC

As campanhas dos jogos: Tag Force 1, 2 e 3 (com o deck emprestado de um colega da Academia em cada capítulo), GX Spirit Caller, Tag Force Evolution, World Championship 2009, 2010 e 2011 e o World Duel Carnival (uma história para cada personagem jogável).

![Tag Force](prints/22_tagforce.jpg)

### Homenagens aos jogos clássicos e Duelos invertidos

Homenagens com decks modernos: Forbidden Memories, Duelists of the Roses, Reshef of Destruction, Sacred Cards, Capsule Monsters, Dark Duel Stories, Monster Capsule Breed & Battle e os chefes do Cross Duel. Nos **Duelos invertidos**, os duelos de história do Link Evolution com os lados trocados: você joga com o deck do rival.

![Duelos invertidos](prints/23_invertidos.jpg)

### Duelos em dupla

Duelo 2 contra 2 com um parceiro da CPU: todos os parceiros e duplas do Tag Force 1 ao 6 e do Tag Force Special, e as Duplas do Anime (Yugi e Kaiba, Jaden e Jesse, Yusei e Jack...). A mão e o deck da tela trocam para quem está na vez.

![Duplas](prints/24_duplas.jpg)

### Mundo dos duelos (Duel Links)

Os mundos do Duel Links com os decks de cada personagem no Duel Links.

### Roguelike

Corridas de 8, 15 ou 25 andares, com todas as eras ou uma só. Você começa com um deck fraco, escolhe cartas depois de cada vitória, escolhe trilhas mais fáceis ou mais difíceis, passa pela loja da Dorothy a cada 3 andares, encontra eventos e descansos e enfrenta um chefe no fim.

![Roguelike](prints/25_roguelike.jpg)

![Mapa do roguelike](prints/26_roguelike_mapa.jpg)

### Circuito competitivo e cápsulas do tempo

Torneios com decks reais do meta do Master Duel (regional, nacional, continental, mundial) e as cápsulas do tempo com decks de torneio de 2005, 2010, 2014 e 2019.

![Circuito](prints/27_circuito.jpg)

### Desafios contra personagens

Centenas de oponentes dos jogos (Tag Force, Millennium Duels, World Duel Carnival), as Lendas com os decks mais fortes de cada um, os Rivais lendários e os Duelos lendários.

### Damas, xadrez, ludo e jogo da velha

Jogos de tabuleiro com os modelos 3D dos parceiros do jogo como peças, contra a CPU.

### Progresso das eras e Galeria de personagens

O **Progresso das eras** mostra quanto você já fez de cada série. A **Galeria** mostra todos os rivais que você já enfrentou e quantas vezes venceu cada um (mais de 800 rostos).

![Progresso](prints/08_progresso.jpg)

![Galeria](prints/06_galeria.jpg)

![Página da galeria](prints/07_galeria_pagina.jpg)

### Loja, missões e modos de jogo

- **Loja**: boosters de cada era, os decks dos personagens (Duel Monsters ao SEVENS, decks do meta e do Master Duel) e uma loja de acessórios com colegas, campos, protetores, ícones, papéis de parede, porta-cards e moedas.
- **Missões**: a tela de missões do jogo funcionando offline, com diárias, semanais, presença, rivais, eras, sagas e conquistas. Ganha-se um ícone de perfil na primeira vitória contra cada personagem.
- **Modos de jogo** (botão Modos): Duelo Livre contra a CPU (com as cartas de todas as eras ou de uma só), Sala de Duelo com amigos pela rede e Torneio.

![Loja de boosters](prints/28_loja_boosters.jpg)

![Loja de decks](prints/29_loja_decks.jpg)

![Loja de acessórios](prints/30_loja_acessorios.jpg)

![Missões](prints/31_missoes.jpg)

![Modos de jogo](prints/32_modos_jogo.jpg)

![Duelo Livre](prints/33_duelo_livre.jpg)

## Duelar com um amigo pela internet

Os dois precisam da mesma versão do mod.

1. Os dois instalam com o comando acima. Quando ele perguntar, quem hospeda escolhe **2 (hospedar)** e o amigo escolhe **1 (entrar)**. O instalador instala o Radmin VPN (rede virtual gratuita).
2. No Radmin VPN, quem hospeda cria uma rede (**Rede > Criar nova rede**) e o amigo entra nela com o mesmo nome e senha.
3. Quem hospeda passa o IP do Radmin dele (começa com **26.**) para o amigo, que digita quando o instalador perguntar (ou depois, pelo atalho **Sala de Duelo - Configurar**).
4. Quem hospeda abre o jogo primeiro. No jogo: **Modos > Criar Sala de Duelo** num PC e **Entrar numa Sala de Duelo** no outro.

Atalho para o amigo que já tem o IP:

```powershell
$sala = "convidado"; $ip = "26.x.x.x"; irm https://raw.githubusercontent.com/CarlosAraujo7/yugioh-cronicas-das-eras/main/install.ps1 | iex
```

## Bom saber

- O save fica em `DataTF1\Players\Local` e não é apagado ao reinstalar. Para recomeçar do zero, apague essa pasta com o jogo fechado.
- O mod usa a própria pasta `DataTF1`, então não mexe nos seus outros mods do YgoMaster.
- O mod vem com o `YgoMaster.exe` e o `YgoMasterClient.exe` modificados (o código está na pasta `src` do pacote).
- Alguns antivírus reclamam do `YgoMasterClient.exe`; isso é normal no YgoMaster.
- "ERRO AO CARREGAR ARQUIVO": feche tudo e abra de novo pelo atalho; se continuar, rode o instalador de novo.

**Desinstalar:** apague a pasta `DataTF1` e os arquivos `.cmd` da pasta `YgoMaster`, renomeie `YgoMaster.exe.original` e `YgoMasterClient.exe.original` de volta para `.exe` e escreva `Data` no arquivo `DataDir.txt`.

## Créditos

- pixeltris, pelo YgoMaster.
- KawaiiTinaTenshi (LE Remaster) e stargust2 (LE Rebuild): os duelos e cenas do anime vêm dos dados do Link Evolution que eles extraíram.
- Yugipedia (artes do Duel Links, do Tag Force e do Master Duel, enredos e decks dos jogos), YGOPRODeck (dados das cartas), masterduelmeta.com e formatlibrary.com (decks de torneio), Real-ESRGAN e lbpcascade_animeface (retratos).
- Feito com a ajuda de um assistente de IA (Claude) no código e nos textos.
- Yu-Gi-Oh! pertence a Kazuki Takahashi, Shueisha e KONAMI. Projeto de fã, sem fins lucrativos.
