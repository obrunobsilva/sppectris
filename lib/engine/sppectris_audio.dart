import 'package:flutter/services.dart';

class SppectrisAudio {
  static bool isMuted = false;

  static void toggleMute() {
    isMuted = !isMuted;
  }

  static void playClick() {
    if (!isMuted) {
      SystemSound.play(SystemSoundType.click);
    }
  }
}
