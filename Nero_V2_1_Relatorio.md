# Nero V2.1

A V2.1 estende o mesmo LocalScript da V2.0. Reutiliza o painel, a busca, os perfis, o registro de conexões, o cache de marcadores e o ciclo de atualização. Visualização, câmera e movimentação têm blocos próprios no arquivo. A instalação continua com um único LocalScript.

## Auditoria antes e depois

A revisão abrangeu todo o conteúdo de `Nero_V1_3_Lite.lua`, `Nero_V2_Completa.lua` e `Nero_V2_Relatorio.md`. A V1.3 foi inspecionada estaticamente. Na tabela, **implementada, mas não testada no cliente** indica que há código para o recurso e que falta a verificação no Roblox. Os testes simulados aparecem abaixo. Nenhum recurso depende de executor.

| Recurso | Antes | V2.1 |
|---|---|---|
| Marcadores de cena e contornos | V1.3 **parcialmente implementada**. A geometria das caixas era aproximada e overlays podiam sobrar após perder a raiz local. A V2.0 introduziu tags e oclusão nativa. | **Implementada, mas não testada no cliente.** Nome, vida de NPC, distância e contorno ocluso. Usa a câmera atual, peça carregada, enquadramento e alcance. |
| ESP de jogadores | V1.3 **parcialmente implementada**, com falhas na limpeza e dependência de projeções estimadas. V2.0 exclui personagens de jogadores. | **Não implementada.** Destinada a objetos marcados pelo autor do mapa e NPCs de teste. A exclusão considera os ancestrais do objeto. |
| Skeleton R6 | V1.3 **parcialmente implementada**. Os segmentos 2D podiam sair da tela e a remoção do jogador deixava instâncias. Ausente na V2.0. | **Implementada, mas não testada no cliente.** Cinco segmentos 3D unem tronco, cabeça e membros do NPC R6. Os endpoints seguem as peças. Ausência ou substituição de uma peça remove ou reconstrói a ligação correspondente. |
| Tracers | V1.3 **parcialmente implementada**. A linha usava a base estimada da caixa e podia ultrapassar o viewport. Ausente na V2.0. | **Implementada, mas não testada no cliente.** Linhas 3D de uma origem explicitamente marcada no mapa até os marcadores ativos. O motor Roblox projeta as linhas na câmera. |
| Identificação de minérios | V1.3 **parcialmente implementada**. A busca por nomes podia produzir falsos positivos e as varreduras podiam se sobrepor. A V2.0 introduziu a tag, sem identificação por tipo. | **Implementada, mas não testada no cliente.** Ferro, enxofre e pedra têm filtros, nomes e cores. A tag indica elegibilidade e o atributo indica o tipo. Um atributo ausente ou desconhecido produz um marcador genérico. |
| Câmera e seleção | V1.3 **parcialmente implementada**. Selecionava jogadores com filtros e podia girar a câmera. Uma expressão booleana podia aplicar o filtro errado. Na V2.0 a câmera era referência de projeção. | **Implementada, mas não testada no cliente.** Seleção manual e cíclica de objetos marcados, em ordem de nome completo. A câmera padrão acompanha a peça via `CameraSubject`. A sessão termina ao devolver a câmera, trocar de câmera, perder o objeto ou remover o personagem local. |
| Velocidade e salto | V1.3 **parcialmente implementada**. Desligar controles não restaurava as propriedades originais e o unload escrevia constantes. Ausente na V2.0. | **Implementada, mas não testada no cliente.** Testes de WalkSpeed e JumpPower para o personagem local, somente no Studio. Os valores são capturados por Humanoid e restaurados ao desligar, reaparecer ou descarregar. |
| Fly, NoClip, salto infinito e gravidade | V1.3 **parcialmente implementada** para Fly e NoClip, com restauração intermitente de colisão. Incluía alterações locais de salto e gravidade. | **Não implementada.** Os ajustes de movimentação recuperados se limitam a testes reversíveis no Studio. A V2.1 preserva as regras de colisão e de gravidade da experiência. |
| Mira automática, seleção de jogadores, Silent Aim e previsão de disparo | V1.3 **parcialmente implementada** para a câmera automática e **não implementada** para Silent Aim. Ausentes na V2.0. | **Não implementada.** A inspeção manual usa objetos de cena. |
| Interface, busca, perfis, diagnóstico e modo econômico | V1.3 **parcialmente implementada**. Controles pequenos, conexões globais acumuladas e persistência dependente de funções externas. A V2.0 trouxe interface responsiva e perfis em memória. | **Implementada, mas não testada no cliente.** Seis abas numa faixa rolável, atalhos de navegação em Início, busca global, perfis reutilizados e registro de erros. |
| UNLOAD | V1.3 **parcialmente implementada**. Captura de atalhos e segmentos aninhados escapavam da limpeza. V2.0 tinha registro central. | **Implementada, mas não testada no cliente.** Remove interface, animação, marcadores, Beams e Attachments, desconecta listeners e libera propriedades mantidas pelo painel. |

## Correções e decisões

- A V2.1 mantém os marcadores em cache enquanto elegíveis. As ligações 3D são reutilizadas enquanto as duas peças continuam válidas. A atualização da cena usa os intervalos herdados de 150 ms ou 350 ms e os limites de 24 ou 12 marcadores. A tag da origem só é consultada quando tracers estão ligados.
- A seleção e os marcadores resolvem a peça no estado atual da cena. Perda de tag, streaming, mudança de `PrimaryPart` ou de câmera não deixam uma seleção apontando indefinidamente para a peça anterior.
- Os testes de movimento salvam os valores por propriedade e por Humanoid. Se outro script já mudou uma propriedade quando a Nero é desligada, o valor externo é preservado. Enquanto o teste está ativo, o controlador da experiência pode disputar as alterações. Use um LocalScript de teste junto a um controlador padrão para validar.
- A busca e as abas trabalham sobre os mesmos controles. Perfis guardam configurações em memória durante a sessão. O registro e o modo econômico foram mantidos.
- O Skeleton R6 representa centros das peças e os segmentos são oclusos pela geometria. Tracers são linhas físicas de visualização da cena, sem renderização sobre paredes. Partes de uma linha podem ficar visíveis onde o trajeto sai de trás de um obstáculo. R15, radar, setas fora da tela e renderização através de paredes ficaram de fora.

## Instalação e teste real

1. Em uma experiência própria, instale o código como LocalScript em **StarterPlayer → StarterPlayerScripts**. Para uma comparação lado a lado, use sessões de Play separadas para cada versão.
2. Marque três peças com `NeroMinerio` e defina o atributo de texto `TipoMinerio` como `ferro`, `enxofre` e `pedra`. Marque um Model de NPC R6 com `NeroRigTeste` e defina sua `PrimaryPart`. Defina apenas uma origem com a tag `NeroOrigemTracer`, usando um BasePart da cena.
3. Ative os marcadores em **Visualização**, ligue Skeleton R6 e Tracers, passe pelo limite de distância e gire a câmera. Compare NPCs R6 e R15, desative um filtro de minério e remova uma tag. Repita com StreamingEnabled. Verifique a oclusão e a limpeza dos objetos externos à interface após UNLOAD.
4. Em **Câmera**, avance entre os objetos, gire manualmente a visão e volte ao personagem. Remova o objeto em foco e faça o personagem reaparecer. Teste também uma experiência com câmera personalizada, onde a ação requer `CameraType.Custom`.
5. Em **Movimentação**, configure o Humanoid com velocidade e salto fora dos padrões antes de iniciar. Ative e desative os testes, reapareça e descarregue durante um teste ativo. Verifique `WalkSpeed`, `UseJumpPower` e `JumpPower` antes e depois.
6. No emulador do Studio, teste toque, arraste da janela, faixa de abas, sliders e busca em retrato e paisagem. Para Android real, use o app oficial com uma cópia privada de propriedade pessoal e atributo booleano `TesteAndroid` no LocalScript. O código exige que o usuário seja o dono para esse modo. Os controles de movimento são exclusivos do Studio.

## Resultados de verificação

- **Compilação Luau:** aprovada para o arquivo V2.1. A compilação verifica a sintaxe e geração de bytecode.
- **Luau com APIs simuladas:** aprovado para acesso, prevenção de duplicatas, minimizar e restaurar, busca, perfis, padrões, FPS e desconexão após unload. O segundo cenário verificou minérios e NPCs marcados, exclusão de personagem de jogador, criação de cinco ligações R6 e dois tracers, remoção de tag, seleção e restauração de câmera, ativação de velocidade e salto, reaparecimento e remoção de todos os Beams e Attachments.
- **Integridade:** as somas SHA-256 dos três arquivos solicitados para leitura foram conferidas antes e depois.
- **Validação pendente:** não houve execução no cliente Roblox, Studio ou Android. Renderização, oclusão, uso com o controlador de câmera real, toque, streaming e impacto em FPS em aparelhos reais permanecem sem confirmação.
