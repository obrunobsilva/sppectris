import 'package:flutter/material.dart';
import '../engine/sppectris_engine.dart';
import '../models/tetromino.dart';

class SppectrisPainter extends CustomPainter {
  final SppectrisEngine engine;
  final bool isDark;

  SppectrisPainter({required this.engine, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final double cellSize = size.width / SppectrisEngine.columns;
    final Paint paint = Paint()..style = PaintingStyle.fill;

    final Paint gridPaint = Paint()
      ..color = isDark
          ? Colors.white.withValues(alpha: 0.05)
          : Colors.black.withValues(alpha: 0.05)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    for (int i = 0; i <= SppectrisEngine.columns; i++) {
      canvas.drawLine(
        Offset(i * cellSize, 0),
        Offset(i * cellSize, size.height),
        gridPaint,
      );
    }

    final int extraLines = (size.height / cellSize).ceil();
    for (int j = 0; j <= extraLines; j++) {
      canvas.drawLine(
        Offset(0, j * cellSize),
        Offset(size.width, j * cellSize),
        gridPaint,
      );
    }

    for (int r = 0; r < SppectrisEngine.rows; r++) {
      for (int c = 0; c < SppectrisEngine.columns; c++) {
        if (engine.board[r][c] != null) {
          _drawBlock(canvas, c, r, cellSize, engine.board[r][c]!, paint);
        }
      }
    }

    if (!engine.isGameOver) {
      final Color pieceColor = tetrominoColors[engine.currentPiece]!;
      for (final point in engine.currentShape) {
        final int x = engine.currentPosition.x + point.x;
        final int y = engine.currentPosition.y + point.y;
        if (y >= 0 && y < SppectrisEngine.rows) {
          _drawBlock(canvas, x, y, cellSize, pieceColor, paint);
        }
      }
    }
  }

  void _drawBlock(
    Canvas canvas,
    int x,
    int y,
    double size,
    Color color,
    Paint paint,
  ) {
    paint.color = color;
    final rect = Rect.fromLTWH(
      x * size + 0.5,
      y * size + 0.5,
      size - 1.0,
      size - 1.0,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(4)),
      paint,
    );

    final Paint highlightPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.25)
      ..style = PaintingStyle.fill;

    final highlightRect = Rect.fromLTWH(
      x * size + 2,
      y * size + 2,
      size - 4,
      size / 4,
    );
    canvas.drawRect(highlightRect, highlightPaint);
  }

  @override
  bool shouldRepaint(covariant SppectrisPainter oldDelegate) => true;
}
