import 'package:audio_session/audio_session.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/common.dart';
import 'package:rxdart/rxdart.dart';

part 'voice_message_state.dart';

class VoiceMessageCubit extends Cubit<VoiceMessageState>
    with WidgetsBindingObserver {
  final player = AudioPlayer();
  final String uriVoice;
  final ItemConversation item;
  VoiceMessageCubit({required this.uriVoice, required this.item})
      : super(VoiceMessageInitial()) {
    init();
  }
  Future<void> init() async {
    WidgetsBinding.instance.addObserver(this);
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.speech());
    // Listen to errors during playback.
    player.playbackEventStream.listen((event) {},
        onError: (Object e, StackTrace stackTrace) {
      print('A stream error occurred: $e');
    });
    // Try to load audio from a source and catch any errors.
    try {
      // AAC example: https://dl.espressif.com/dl/audio/ff-16b-2c-44100hz.aac
      await player.setAudioSource(AudioSource.uri(Uri.parse(uriVoice)));
      // "https://lapaz-bucket.s3.us-east-2.amazonaws.com/file_example_MP3_700KB.mp3")));
    } on PlayerException catch (e) {
      print("Error loading audio source: $e");
    }
  }

  @override
  Future<void> close() {
    // ambiguate(WidgetsBinding.instance)!.removeObserver(this);
    // player.dispose();
    return super.close();
  }

  closeControler() {
    player.dispose();
  }

  Stream<PositionData> get positionDataStream =>
      Rx.combineLatest3<Duration, Duration, Duration?, PositionData>(
          player.positionStream,
          player.bufferedPositionStream,
          player.durationStream,
          (position, bufferedPosition, duration) => PositionData(
              position, bufferedPosition, duration ?? Duration.zero));
}

// T? ambiguate<T>(T? value) => value;
