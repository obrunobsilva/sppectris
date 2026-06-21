import 'dart:math';
import 'package:flutter/material.dart';

enum Tetromino { I, J, L, O, S, T, Z }

const Map<Tetromino, List<Point<int>>> tetrominoShapes = {
  Tetromino.I: [Point(0, -1), Point(0, 0), Point(0, 1), Point(0, 2)],
  Tetromino.J: [Point(-1, -1), Point(0, -1), Point(0, 0), Point(0, 1)],
  Tetromino.L: [Point(1, -1), Point(0, -1), Point(0, 0), Point(0, 1)],
  Tetromino.O: [Point(0, 0), Point(1, 0), Point(0, 1), Point(1, 1)],
  Tetromino.S: [Point(1, -1), Point(0, -1), Point(0, 0), Point(-1, 0)],
  Tetromino.T: [Point(-1, 0), Point(0, 0), Point(1, 0), Point(0, 1)],
  Tetromino.Z: [Point(-1, -1), Point(0, -1), Point(0, 0), Point(1, 0)],
};

const Map<Tetromino, Color> tetrominoColors = {
  Tetromino.I: Colors.cyan,
  Tetromino.J: Colors.blue,
  Tetromino.L: Colors.orange,
  Tetromino.O: Colors.yellow,
  Tetromino.S: Colors.green,
  Tetromino.T: Colors.purple,
  Tetromino.Z: Colors.red,
};
