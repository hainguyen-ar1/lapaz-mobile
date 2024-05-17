import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'reception_state.dart';

class ReceptionCubit extends Cubit<ReceptionState> {
  ReceptionCubit() : super(ReceptionState(showHistory: false));

  showHistory() {
    emit(state.copyWith(showHistory: true));
  }

  showReception() {
    emit(state.copyWith(showHistory: false));
  }
}
