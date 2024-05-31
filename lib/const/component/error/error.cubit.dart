import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'error.cubit.state.dart';

class ErrorCubit extends Cubit<ErrorState> {
  ErrorCubit() : super(const ErrorState());

  void showDialog({VoidCallback? anotherAction, required String? messageErr}) {
    if (anotherAction != null) {
      anotherAction();
    } else {
      emit(state.copyWith(
          status: ErrorStatus.showing, messageErr: messageErr ?? ''));
    }
  }

  void closeDialog() {
    print('---close dialog');
    emit(state.copyWith(status: ErrorStatus.close));
  }
}
