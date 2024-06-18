part of 'conversation_order_cubit.dart';

class ConversationOrderState extends Equatable {
  final int roomId;
  final List<ItemConversation> conversations;
  final int sendMess;
  const ConversationOrderState(
      {required this.conversations,
      required this.sendMess,
      required this.roomId});

  @override
  List<Object> get props => [conversations, sendMess, roomId];

  ConversationOrderState copyWith(
      {List<ItemConversation>? conversations, int? sendMess, int? roomId}) {
    return ConversationOrderState(
        conversations: conversations ?? this.conversations,
        sendMess: sendMess ?? this.sendMess,
        roomId: roomId ?? this.roomId);
  }
}
