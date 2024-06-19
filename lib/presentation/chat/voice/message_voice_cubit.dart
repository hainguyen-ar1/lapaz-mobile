import 'dart:io';

import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/repositories/tablet_chat_repo.dart';
import 'package:path_provider/path_provider.dart';
// ignore: depend_on_referenced_packages
import 'package:path/path.dart' as pathuri;

class MessageVoiceCubit extends Cubit<MessageVoiceState> {
  final TabletChatRepo tabletChatRepo;
  late PlayerController playerController;
  final ItemConversation item;
  MessageVoiceCubit({required this.tabletChatRepo, required this.item})
      : super(MessageVoiceState.initial) {
    loadFile();
  }
  void loadFile() async {
    playerController = PlayerController();
    emit(MessageVoiceState.loading);
    //audio
    var uriAudio = "";
    if (item.documentsVoice != null && item.documentsVoice!.isNotEmpty) {
      uriAudio = item.documentsVoice![0];
      var director = await getApplicationDocumentsDirectory();
      String fileName = pathuri.basename(uriAudio);
      var path = (item.isLocalMessage ?? false)
          ? item.documentsVoice![0]
          : "${director.path}/$fileName";
      File file = File(path);

      if (await file.exists()) {
        // print('---exits file: $path');
        print('---build player exists: $path item ${item.id}');
        await playerController.preparePlayer(
          path: path,
          shouldExtractWaveform: true,
          noOfSamples: 100,
          volume: 1.0,
        );
        emit(MessageVoiceState.success);
      } else {
        // print('---dowload audio: $uriAudio');
        var pathDownload = await tabletChatRepo.dowloadAudio(
            url: uriAudio, filename: fileName);
        // print('---path download: $pathDownload');
        if (pathDownload.isNotEmpty) {
          print('---build player download: $pathDownload item ${item.id}');
          await playerController.preparePlayer(
            path: pathDownload,
            shouldExtractWaveform: true,
            noOfSamples: 100,
            volume: 1.0,
          );
          emit(MessageVoiceState.success);
        } else {
          emit(MessageVoiceState.fail);
        }
      }
    } else {
      emit(MessageVoiceState.fail);
    }
  }

  @override
  Future<void> close() {
    playerController.dispose();
    return super.close();
  }

  void playVideo() {
    if (playerController.playerState == PlayerState.playing) {
      print('---pause');
      playerController.pausePlayer();
    } else {
      playerController.startPlayer(finishMode: FinishMode.pause);
      print('---start');
    }
  }
}

enum MessageVoiceState { initial, loading, success, fail }
