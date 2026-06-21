import 'dart:async';
import 'package:flutter/material.dart';
import '../engine/sppectris_audio.dart';

class GameControls extends StatefulWidget {
  final VoidCallback onLeft;
  final VoidCallback onRight;
  final VoidCallback onRotate;
  final VoidCallback onDown;

  const GameControls({
    super.key,
    required this.onLeft,
    required this.onRight,
    required this.onRotate,
    required this.onDown,
  });

  @override
  State<GameControls> createState() => _GameControlsState();
}

class _GameControlsState extends State<GameControls> {
  Timer? _holdTimer;

  void _startHolding(VoidCallback action, int speedMs) {
    action();
    SppectrisAudio.playClick();
    _holdTimer?.cancel();
    _holdTimer = Timer.periodic(Duration(milliseconds: speedMs), (timer) {
      action();
      SppectrisAudio.playClick();
    });
  }

  void _stopHolding() {
    _holdTimer?.cancel();
  }

  @override
  void dispose() {
    _holdTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              _buildHoldableButton(
                Icons.arrow_back,
                () => _startHolding(widget.onLeft, 90),
              ),
              const SizedBox(width: 16),
              _buildHoldableButton(
                Icons.arrow_forward,
                () => _startHolding(widget.onRight, 90),
              ),
            ],
          ),
          Row(
            children: [
              _buildStandardButton(
                Icons.rotate_right,
                widget.onRotate,
                color: Colors.blue,
              ),
              const SizedBox(width: 16),
              _buildHoldableButton(
                Icons.arrow_downward,
                () => _startHolding(widget.onDown, 50),
                color: Colors.green,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStandardButton(
    IconData icon,
    VoidCallback onPressed, {
    Color? color,
  }) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon),
        iconSize: 32,
        color: color,
        style: IconButton.styleFrom(
          backgroundColor:
              color?.withValues(alpha: 0.1) ??
              Colors.grey.withValues(alpha: 0.1),
          padding: const EdgeInsets.all(16),
        ),
        onPressed: () {
          SppectrisAudio.playClick();
          onPressed();
        },
      ),
    );
  }

  Widget _buildHoldableButton(
    IconData icon,
    VoidCallback onLongPressStart, {
    Color? color,
  }) {
    return GestureDetector(
      onTapDown: (_) => onLongPressStart(),
      onTapUp: (_) => _stopHolding(),
      onTapCancel: () => _stopHolding(),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: CircleAvatar(
          radius: 32,
          backgroundColor:
              color?.withValues(alpha: 0.1) ??
              Colors.grey.withValues(alpha: 0.1),
          child: Icon(icon, size: 32, color: color),
        ),
      ),
    );
  }
}
