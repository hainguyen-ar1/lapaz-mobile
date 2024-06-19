import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

class MessVoiceGlobalCubit extends Cubit<MessVoiceGlobalState> {
  MessVoiceGlobalCubit() : super(MessVoiceGlobalState.initial);
}

enum MessVoiceGlobalState { initial, loading, success, fail }
