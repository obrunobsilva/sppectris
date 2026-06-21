import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/tetromino.dart';

class SppectrisEngine {
  static const int columns = 10;
  static const int rows = 20;

  List<List<Color?>> board = List.generate(
    rows,
    (_) => List.filled(columns, null),
  );

  late Point<int> currentPosition;
  late Tetromino currentPiece;
  late List<Point<int>> currentShape;

  int score = 0;
  int linesCleared = 0;
  int level = 1;
  bool isGameOver = false;

  SppectrisEngine() {
    _spawnPiece();
  }

  void _spawnPiece() {
    final random = Random();
    currentPiece = Tetromino.values[random.nextInt(Tetromino.values.length)];
    currentShape = List.from(tetrominoShapes[currentPiece]!);

    int minY = 0;
    for (final point in currentShape) {
      if (point.y < minY) minY = point.y;
    }
    currentPosition = Point(5, -minY);

    if (_checkCollision(currentPosition, currentShape)) {
      isGameOver = true;
      _clearSavedGame();
    }
  }

  bool _checkCollision(Point<int> position, List<Point<int>> shape) {
    for (final point in shape) {
      final int x = position.x + point.x;
      final int y = position.y + point.y;

      if (x < 0 || x >= columns || y >= rows) return true;
      if (y >= 0 && board[y][x] != null) return true;
    }
    return false;
  }

  void moveLeft() => _move(const Point(-1, 0));
  void moveRight() => _move(const Point(1, 0));

  bool moveDown() {
    if (isGameOver) return false;

    if (!_move(const Point(0, 1))) {
      _freezePiece();
      _clearLines();
      _spawnPiece();
      saveGameProgress();
      return true;
    }
    return false;
  }

  bool _move(Point<int> offset) {
    final newPosition = Point(
      currentPosition.x + offset.x,
      currentPosition.y + offset.y,
    );
    if (!_checkCollision(newPosition, currentShape)) {
      currentPosition = newPosition;
      return true;
    }
    return false;
  }

  void rotate() {
    if (currentPiece == Tetromino.O) return;

    final List<Point<int>> rotatedShape = currentShape.map((point) {
      return Point(-point.y, point.x);
    }).toList();

    if (!_checkCollision(currentPosition, rotatedShape)) {
      currentShape = rotatedShape;
    }
  }

  void _freezePiece() {
    for (final point in currentShape) {
      final int x = currentPosition.x + point.x;
      final int y = currentPosition.y + point.y;
      if (y >= 0 && y < rows && x >= 0 && x < columns) {
        board[y][x] = tetrominoColors[currentPiece];
      }
    }
  }

  void _clearLines() {
    int linesInThisTurn = 0;

    for (int y = rows - 1; y >= 0; y--) {
      if (board[y].every((cell) => cell != null)) {
        board.removeAt(y);
        board.insert(0, List.filled(columns, null));
        linesInThisTurn++;
        y++;
      }
    }

    if (linesInThisTurn > 0) {
      linesCleared += linesInThisTurn;
      final List<int> pointRewards = List.of({0, 40, 100, 300, 1200});
      score += pointRewards[min(linesInThisTurn, 4)] * level;
      level = (score ~/ 1000) + 1;
    }
  }

  void reset() {
    board = List.generate(rows, (_) => List.filled(columns, null));
    score = 0;
    linesCleared = 0;
    level = 1;
    isGameOver = false;
    _spawnPiece();
    _clearSavedGame();
  }

  Duration get gameSpeed {
    final int speedMs = max(100, 600 - (level * 40));
    return Duration(milliseconds: speedMs);
  }

  Future<void> saveGameProgress() async {
    final prefs = await SharedPreferences.getInstance();

    List<List<int>> boardData = List.generate(
      rows,
      (r) => List.generate(columns, (c) {
        final color = board[r][c];
        if (color == null) return -1;
        return color.toARGB32();
      }),
    );

    await prefs.setString('sppectris_board', jsonEncode(boardData));
    await prefs.setInt('sppectris_score', score);
    await prefs.setInt('sppectris_lines', linesCleared);
    await prefs.setInt('sppectris_level', level);
  }

  Future<bool> loadGameProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final String? boardString = prefs.getString('sppectris_board');

    if (boardString == null) return false;

    List<dynamic> decodedBoard = jsonDecode(boardString);
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < columns; c++) {
        int colorValue = decodedBoard[r][c];
        board[r][c] = colorValue == -1 ? null : Color(colorValue);
      }
    }

    score = prefs.getInt('sppectris_score') ?? 0;
    linesCleared = prefs.getInt('sppectris_lines') ?? 0;
    level = prefs.getInt('sppectris_level') ?? 1;
    isGameOver = false;

    _spawnPiece();
    return true;
  }

  Future<void> _clearSavedGame() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('sppectris_board');
  }
}
