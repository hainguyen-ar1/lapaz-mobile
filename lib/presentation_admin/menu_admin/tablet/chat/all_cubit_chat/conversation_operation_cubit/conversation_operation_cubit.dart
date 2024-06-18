import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'conversation_operation_state.dart';

class ConversationOperationCubit extends Cubit<ConversationOperationState> {
  ConversationOperationCubit() : super(ConversationOperationInitial());
}
