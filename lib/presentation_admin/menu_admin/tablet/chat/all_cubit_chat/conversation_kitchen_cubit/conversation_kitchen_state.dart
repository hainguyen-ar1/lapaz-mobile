part of 'conversation_kitchen_cubit.dart';

class ConversationKitchenState extends Equatable {
  final int roomId;
  final List<ItemConversation> conversations;
  final int sendMess;
  const ConversationKitchenState(
      {required this.roomId,
      required this.conversations,
      required this.sendMess});

  @override
  List<Object> get props => [roomId, conversations, sendMess];
  ConversationKitchenState copyWith({
    int? roomId,
    List<ItemConversation>? conversations,
    int? sendMess,
  }) {
    return ConversationKitchenState(
      roomId: roomId ?? this.roomId,
      conversations: conversations ?? this.conversations,
      sendMess: sendMess ?? this.sendMess,
    );
  }
}
