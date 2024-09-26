import 'package:flutter/material.dart';
import 'package:lapaz/const/style/color.asset.dart';

enum ConversationType {
  adminVtuber,
  adminOrder,
  adminOperation,
  adminKitchen,
  vtuberAdmin,
  customer
}

extension ValueOnConversationType on ConversationType {
  ColorConversationType getColor() {
    switch (this) {
      case ConversationType.adminVtuber:
        return ColorConversationType(
          ownerText: Colors.white,
          ownerBackground: const Color(0xFFF28DA8),
          otherText: Colors.black,
          otherBackground: Colors.white,
          voiceDuration: Colors.white,
          voiceBackground: const Color(0xFFF28DA8),
          voiceBackgroundButton: Colors.white,
          voiceButton: const Color(0xFFF28DA8),
          waveFormBackground: MyColor.neutral200,
          waveFormProgress: Colors.white,
          otherVoiceDuration: MyColor.neutral500,
          otherVoiceBackground: Colors.white,
          otherVoiceBackgroundButton: const Color(0xFFF28DA8),
          otherVoiceButton: Colors.white,
          otherWaveFormBackground: MyColor.neutral200,
          otherWaveFormProgress: const Color(0xFFF28DA8),
        );
      case ConversationType.adminOrder:
        return ColorConversationType(
          ownerText: Colors.white,
          ownerBackground: MyColor.primary500,
          otherText: Colors.black,
          otherBackground: Colors.white,
          voiceDuration: Colors.white,
          voiceBackground: MyColor.primary500,
          voiceBackgroundButton: Colors.white,
          voiceButton: MyColor.primary500,
          waveFormBackground: MyColor.neutral200,
          waveFormProgress: Colors.white,
          otherVoiceDuration: MyColor.neutral500,
          otherVoiceBackground: Colors.white,
          otherVoiceBackgroundButton: MyColor.primary500,
          otherVoiceButton: Colors.white,
          otherWaveFormBackground: MyColor.neutral200,
          otherWaveFormProgress: MyColor.primary500,
        );
      case ConversationType.adminOperation:
        return ColorConversationType(
          ownerText: Colors.white,
          ownerBackground: MyColor.secondary500,
          otherText: MyColor.secondary500,
          otherBackground: Colors.white,
          voiceDuration: Colors.white,
          voiceBackground: MyColor.secondary500,
          voiceBackgroundButton: Colors.white,
          voiceButton: MyColor.secondary500,
          waveFormBackground: MyColor.neutral200,
          waveFormProgress: Colors.white,
          otherVoiceDuration: MyColor.neutral500,
          otherVoiceBackground: Colors.white,
          otherVoiceBackgroundButton: MyColor.secondary500,
          otherVoiceButton: Colors.white,
          otherWaveFormBackground: MyColor.neutral200,
          otherWaveFormProgress: MyColor.secondary500,
        );
      case ConversationType.adminKitchen:
        return ColorConversationType(
          ownerText: Colors.white,
          ownerBackground: const Color(0xFF2274A5),
          otherText: const Color(0xFF2274A5),
          otherBackground: Colors.white,
          voiceDuration: Colors.white,
          voiceBackground: const Color(0xFF2274A5),
          voiceBackgroundButton: Colors.white,
          voiceButton: const Color(0xFF2274A5),
          waveFormBackground: MyColor.neutral200,
          waveFormProgress: Colors.white,
          otherVoiceDuration: MyColor.neutral500,
          otherVoiceBackground: Colors.white,
          otherVoiceBackgroundButton: const Color(0xFF2274A5),
          otherVoiceButton: Colors.white,
          otherWaveFormBackground: MyColor.neutral200,
          otherWaveFormProgress: const Color(0xFF2274A5),
        );
      case ConversationType.vtuberAdmin:
        return ColorConversationType(
          ownerText: Colors.black,
          ownerBackground: Colors.white,
          otherText: Colors.white,
          otherBackground: const Color(0xFFF28DA8),
          voiceDuration: MyColor.neutral500,
          voiceBackground: Colors.white,
          voiceBackgroundButton: const Color(0xFFF28DA8),
          voiceButton: Colors.white,
          waveFormBackground: MyColor.neutral200,
          waveFormProgress: const Color(0xFFF28DA8),
          otherVoiceDuration: Colors.white,
          otherVoiceBackground: const Color(0xFFF28DA8),
          otherVoiceBackgroundButton: Colors.white,
          otherVoiceButton: const Color(0xFFF28DA8),
          otherWaveFormBackground: MyColor.neutral200,
          otherWaveFormProgress: Colors.white,
        );
      case ConversationType.customer:
        return ColorConversationType(
          ownerText: Colors.white,
          ownerBackground: MyColor.primary500,
          otherText: Colors.black,
          otherBackground: Colors.white,
          voiceDuration: Colors.white,
          voiceBackground: MyColor.primary500,
          voiceBackgroundButton: Colors.white,
          voiceButton: MyColor.primary500,
          waveFormBackground: MyColor.neutral200,
          waveFormProgress: Colors.white,
          otherVoiceDuration: MyColor.neutral500,
          otherVoiceBackground: Colors.white,
          otherVoiceBackgroundButton: MyColor.primary500,
          otherVoiceButton: Colors.white,
          otherWaveFormBackground: MyColor.neutral200,
          otherWaveFormProgress: MyColor.primary500,
        );
    }
  }
}

class ColorConversationType {
  final Color ownerText;
  final Color ownerBackground;
  final Color otherText;
  final Color otherBackground;
  final Color voiceDuration;
  final Color voiceBackground;
  final Color voiceBackgroundButton;
  final Color voiceButton;
  final Color waveFormBackground;
  final Color waveFormProgress;
  final Color otherVoiceDuration;
  final Color otherVoiceBackground;
  final Color otherVoiceBackgroundButton;
  final Color otherVoiceButton;
  final Color otherWaveFormBackground;
  final Color otherWaveFormProgress;

  ColorConversationType({
    required this.ownerText,
    required this.ownerBackground,
    required this.otherText,
    required this.otherBackground,
    required this.voiceDuration,
    required this.voiceBackground,
    required this.voiceBackgroundButton,
    required this.voiceButton,
    required this.waveFormBackground,
    required this.waveFormProgress,
    required this.otherVoiceDuration,
    required this.otherVoiceBackground,
    required this.otherVoiceBackgroundButton,
    required this.otherVoiceButton,
    required this.otherWaveFormBackground,
    required this.otherWaveFormProgress,
  });
}
