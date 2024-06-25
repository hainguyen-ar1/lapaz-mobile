part of 'conversation_operation_cubit.dart';

class ConversationOperationState extends Equatable {
  final int roomId;
  final List<ItemConversation> conversations;
  final int sendMess;
  const ConversationOperationState(
      {required this.roomId,
      required this.conversations,
      required this.sendMess});

  @override
  List<Object> get props => [roomId, conversations, sendMess];

  ConversationOperationState copyWith({
    int? roomId,
    List<ItemConversation>? conversations,
    int? sendMess,
  }) {
    return ConversationOperationState(
      roomId: roomId ?? this.roomId,
      conversations: conversations ?? this.conversations,
      sendMess: sendMess ?? this.sendMess,
    );
  }
}
