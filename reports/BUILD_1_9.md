# NERO V1 — BLACK CAT | Build 1.9
## Objetivo
Simplificar a interface e retirar temporariamente modulos especificos, preservando o historico.
Base: [Build 1.8](../Nero_V1_Build_1_8_Black_Cat.lua).
Script: [Build 1.9](../Nero_V1_Build_1_9_Black_Cat.lua).
Commit do script: a0e003594ac41f4066aec9055cb76908ff0be14a.

## Adicionado
- Nenhum modulo novo solicitado. Adicionado controle interno de arquivamento do DEGRADE.

## Removido
- Aimbot de arco: implementacao, controles, HUD e hook de mira.
- Camera/mira em terceira pessoa: implementacao, controles, atalhos proprios e inicializacao.
- Atalhos e abas Arco, Camera 3P, DEGRADE e Diagnostico de objetos no painel.

## Ocultado / desativado
- DEGRADE: codigo do modulo de Chams mantido no arquivo, protegido por flag desativada. A indexacao antiga nao inicia e configuracoes salvas nao reativam os marcadores de minerios/hotspots.
- Diagnostico especifico do DEGRADE retirado da navegacao junto ao modulo.
- A Freecam geral e a escalada geral foram preservadas por serem controles independentes.

## Corrigido
- Revisao do Team Check baseado no sistema padrao Roblox Teams: considera Neutral e equipes ausentes.
- Corrigida selecao booleana entre configuracoes Team Check da mira suave e rapida, que antes podia usar a configuracao errada quando a segunda estava desligada.
- Limitacao: jogos com sistema proprio de equipes, squads ou faccoes nao podem ser identificados de forma universal pelo Roblox Teams. Nao foi adicionada uma integracao especifica nem feita promessa de compatibilidade universal.

## Preservado
- Nome NERO V1, tema Black Cat, layout, busca, switches, animacoes opcionais, skins, FullBright V3, Freecam geral, controles restantes e perfis.
- Build 1.8 e builds anteriores permanecem disponiveis.
- FullBright foi separado do modulo de arco que antes compartilhava sua inicializacao.

## Nao implementado / pendencias
- Nenhum sistema novo de equipes personalizado.
- Arquivos locais de animacao continuam dependendo do pacote de artes e suporte do ambiente; nao foram republicados nesta build.
- Nenhuma alteracao de outras funcionalidades foi solicitada.

## Verificacao
- Arquivo publicado e relido no GitHub.
- Revisao estatica de pontos de entrada removidos, flag DEGRADE, navegacao, Team Check e preservacao do FullBright.
- Sem teste em Roblox, sem validacao de sintaxe por compilador Luau e sem medicao de FPS nesta sessao. Nao se afirma que a build esteja validada em jogo.
- Linhas: 3525 -> 2628. Reducao de 897 linhas; nao equivale a ganho de FPS medido.

## Proximos passos
- Validar a interface, FullBright, Freecam e carregamento de perfis.
- Verificar comportamento do Team Check em experiencia propria com equipes padrao, jogadores neutros e sem equipes.
- Manter DEGRADE arquivado ate nova decisao.
