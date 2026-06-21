import 'dart:async';
import 'package:flutter/material.dart';
import '../engine/sppectris_engine.dart';
import '../engine/sppectris_audio.dart';
import '../components/score_board.dart';
import '../components/game_controls.dart';
import '../components/sppectris_painter.dart';

class SppectrisGameScreen extends StatefulWidget {
  const SppectrisGameScreen({super.key});

  @override
  State<SppectrisGameScreen> createState() => _SppectrisGameScreenState();
}

class _SppectrisGameScreenState extends State<SppectrisGameScreen> {
  late SppectrisEngine _engine;
  Timer? _gameTimer;
  bool _isPaused = false;
  bool _isInitialLoading = true;

  @override
  void initState() {
    super.initState();
    _engine = SppectrisEngine();
    _setupGame();
  }

  Future<void> _setupGame() async {
    await _engine.loadGameProgress();
    if (mounted) {
      setState(() {
        _isInitialLoading = false;
      });
      _startGameLoop();
    }
  }

  void _startGameLoop() {
    _gameTimer?.cancel();
    _gameTimer = Timer.periodic(_engine.gameSpeed, (timer) {
      if (!_isPaused && !_engine.isGameOver) {
        setState(() {
          final pieceFrozen = _engine.moveDown();
          if (pieceFrozen) {
            _startGameLoop();
          }
        });
      } else if (_engine.isGameOver) {
        _gameTimer?.cancel();
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isInitialLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SPPECTRIS',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              SppectrisAudio.playClick();
              setState(() {
                _engine.reset();
                _startGameLoop();
              });
            },
          ),
          IconButton(
            icon: Icon(
              SppectrisAudio.isMuted ? Icons.volume_off : Icons.volume_up,
            ),
            onPressed: () {
              setState(() {
                SppectrisAudio.toggleMute();
                SppectrisAudio.playClick();
              });
            },
          ),
          if (!_engine.isGameOver)
            IconButton(
              icon: Icon(_isPaused ? Icons.play_arrow : Icons.pause),
              onPressed: () {
                SppectrisAudio.playClick();
                setState(() => _isPaused = !_isPaused);
              },
            ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final double availableHeight = constraints.maxHeight;
                  final double availableWidth = constraints.maxWidth;

                  double calculatedHeight = availableHeight * 0.75;
                  double boardWidth = calculatedHeight / 2;

                  if (boardWidth > availableWidth * 0.95) {
                    boardWidth = availableWidth * 0.95;
                    calculatedHeight = boardWidth * 2;
                  }

                  final double cellSize = boardWidth / SppectrisEngine.columns;
                  final double exactBoardHeight =
                      cellSize * SppectrisEngine.rows;

                  return Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ScoreBoard(
                        score: _engine.score,
                        level: _engine.level,
                        isDark: isDark,
                      ),
                      Center(
                        child: Container(
                          width: boardWidth,
                          height: exactBoardHeight,
                          decoration: BoxDecoration(
                            color: isDark ? Colors.grey : Colors.grey,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.15),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: CustomPaint(
                            painter: SppectrisPainter(
                              engine: _engine,
                              isDark: isDark,
                            ),
                          ),
                        ),
                      ),
                      GameControls(
                        onLeft: _engine.isGameOver
                            ? () {}
                            : () => setState(() => _engine.moveLeft()),
                        onRight: _engine.isGameOver
                            ? () {}
                            : () => setState(() => _engine.moveRight()),
                        onRotate: _engine.isGameOver
                            ? () {}
                            : () => setState(() => _engine.rotate()),
                        onDown: _engine.isGameOver
                            ? () {}
                            : () => setState(() => _engine.moveDown()),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          if (_engine.isGameOver)
            Positioned.fill(
              child: Container(
                color: Colors.black.withValues(alpha: 0.85),
                child: Center(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 32),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.grey : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.4),
                          blurRadius: 25,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'GAME OVER',
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.w900,
                            color: Colors.red,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Pontuação Final',
                          style: TextStyle(
                            fontSize: 14,
                            color: isDark ? Colors.grey : Colors.grey,
                          ),
                        ),
                        Text(
                          '${_engine.score}',
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () {
                            SppectrisAudio.playClick();
                            setState(() {
                              _engine.reset();
                              _startGameLoop();
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 14,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          child: const Text(
                            'JOGAR NOVAMENTE',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
