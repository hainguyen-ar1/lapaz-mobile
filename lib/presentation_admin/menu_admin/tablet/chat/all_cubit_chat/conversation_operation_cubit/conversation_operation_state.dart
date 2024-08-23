part of 'conversation_operation_cubit.dart';

class ConversationOperationState extends Equatable {
  final int roomId;
  final List<ItemConversation> conversations;
  final int conversationChange;
  final int sendMess;
  const ConversationOperationState(
      {required this.roomId,
      required this.conversations,
      required this.conversationChange,
      required this.sendMess});

  @override
  List<Object> get props =>
      [roomId, conversations, sendMess, conversationChange];

  ConversationOperationState copyWith({
    int? roomId,
    List<ItemConversation>? conversations,
    int? conversationChange,
    int? sendMess,
  }) {
    return ConversationOperationState(
      roomId: roomId ?? this.roomId,
      conversations: conversations ?? this.conversations,
      conversationChange: conversationChange ?? this.conversationChange,
      sendMess: sendMess ?? this.sendMess,
    );
  }
}
