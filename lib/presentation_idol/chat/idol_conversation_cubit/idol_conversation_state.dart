part of 'idol_conversation_cubit.dart';

class IdolConversationState extends Equatable {
  final int roomId;
  final List<ItemConversation> conversations;
  final int sendMess;

  const IdolConversationState(
      {required this.roomId,
      required this.conversations,
      required this.sendMess});

  @override
  List<Object> get props => [roomId, conversations, sendMess];

  IdolConversationState copyWith(
      {int? roomId, List<ItemConversation>? conversations, int? sendMess}) {
    return IdolConversationState(
        roomId: roomId ?? this.roomId,
        conversations: conversations ?? this.conversations,
        sendMess: sendMess ?? this.sendMess);
  }
}
