# Sppectris

Jogo de blocos no estilo clássico de empilhar tetrominós, desenvolvido em **Flutter** com engine própria, do zero.

O Sppectris traz as sete peças clássicas (I, J, L, O, S, T e Z) em um tabuleiro de 10 × 20, com pontuação, níveis e velocidade crescente — direto ao ponto, como um bom jogo arcade de bolso.

## Funcionalidades

- **Tela inicial** com "PRESS START" para começar a partida
- **Tabuleiro de 10 × 20** desenhado com `CustomPainter`, com as sete peças clássicas coloridas
- **Controles na tela** para mover para os lados, girar e acelerar a queda, com suporte a segurar o botão para repetir o movimento
- **Pontuação clássica** por linhas eliminadas (40, 100, 300 e 1200 pontos, multiplicados pelo nível)
- **Níveis progressivos**: a cada 1000 pontos o nível sobe e as peças caem mais rápido
- **Placar** com pontuação e nível durante a partida
- **Pausar e retomar** o jogo a qualquer momento
- **Reiniciar a partida** pelo botão de atualização
- **Progresso salvo automaticamente**: ao fechar e reabrir o app, a partida continua de onde parou
- **Efeito sonoro de clique** nos controles, com opção de silenciar
- **Tela de fim de jogo** com a pontuação final e botão para jogar novamente
- **Tema claro e escuro** seguindo o sistema

## Tecnologias

- [Flutter](https://flutter.dev) / Dart
- Engine de jogo própria (tabuleiro, colisão, rotação e eliminação de linhas)
- `CustomPainter` — desenho do tabuleiro e das peças
- `shared_preferences` — salvamento local do progresso da partida

## Como rodar

Pré-requisito: [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado.

```bash
git clone https://github.com/obrunobsilva/sppectris.git
cd sppectris
flutter pub get
flutter run
```

## Autor

Desenvolvido por **Bruno Silva** — Flutter Developer | AI Engineer.

- Instagram: [@obrunobsilva](https://instagram.com/obrunobsilva)
- LinkedIn: [@obrunobsilva](https://www.linkedin.com/in/obrunobsilva)
