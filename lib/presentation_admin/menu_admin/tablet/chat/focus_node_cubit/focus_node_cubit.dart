import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'focus_node_state.dart';

class FocusNodeCubit extends Cubit<FocusNodeState> {
  FocusNode focusNode = FocusNode();
  FocusNode focusNode1 = FocusNode();
  FocusNodeCubit() : super(const FocusNodeState()) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      focusNode.requestFocus();
    });
  }
}
