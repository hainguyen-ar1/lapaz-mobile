import 'dart:async';

import 'package:audioplayers/audioplayers.dart' as ap;
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'record_player_global_state.dart';

class RecordPlayerGlobalCubit extends Cubit<RecordPlayerGlobalState> {
  final String source;
  final audioPlayer = ap.AudioPlayer()..setReleaseMode(ReleaseMode.stop);
  late StreamSubscription<void> playerStateChangedSubscription;
  late StreamSubscription<Duration> durationChangedSubscription;
  late StreamSubscription<Duration> positionChangedSubscription;
  RecordPlayerGlobalCubit({required this.source})
      : super(const RecordPlayerGlobalState(
          position: Duration(),
          duration: Duration(),
          isPlaying: false,
        )) {
    initPlayer();
  }
  initPlayer() {
    playerStateChangedSubscription =
        audioPlayer.onPlayerComplete.listen((state) async {
      await stop();
    });

    audioPlayer.onPlayerStateChanged.listen((statePlayer) {
      print('---change state: $statePlayer');
      emit(state.copyWith(
        isPlaying: statePlayer == PlayerState.playing,
      ));
    });
    durationChangedSubscription = audioPlayer.onDurationChanged.listen(
      (duration) {
        print('---change duration: $duration');
        emit(state.copyWith(duration: duration));
      },
    );
    positionChangedSubscription = audioPlayer.onPositionChanged.listen(
      (position) {
        print('---change position: $position');
        emit(state.copyWith(position: position));
      },
    );

    audioPlayer.setSource(_source);
  }

  Future<void> play() async {
    emit(state.copyWith(isPlaying: true));
    audioPlayer.play(_source);
  }

  Future<void> pause() async {
    emit(state.copyWith(isPlaying: false));
    await audioPlayer.pause();
  }

  Future<void> stop() async {
    await audioPlayer.stop();
  }

  Source get _source =>
      kIsWeb ? ap.UrlSource(source) : ap.DeviceFileSource(source);
}
