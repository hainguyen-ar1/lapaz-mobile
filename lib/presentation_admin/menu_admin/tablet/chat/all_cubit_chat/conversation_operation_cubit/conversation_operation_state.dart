part of 'conversation_operation_cubit.dart';

sealed class ConversationOperationState extends Equatable {
  const ConversationOperationState();

  @override
  List<Object> get props => [];
}

final class ConversationOperationInitial extends ConversationOperationState {}
