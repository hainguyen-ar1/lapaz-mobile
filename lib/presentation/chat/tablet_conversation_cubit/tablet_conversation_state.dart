part of 'tablet_conversation_cubit.dart';

class TabletConversationState extends Equatable {
  final int roomId;
  final List<ItemConversation> conversations;
  final int sendMess;

  const TabletConversationState(
      {required this.roomId,
      required this.conversations,
      required this.sendMess});

  @override
  List<Object> get props => [
        roomId,
        conversations,
        sendMess,
      ];

  TabletConversationState copyWith({
    int? roomId,
    List<ItemConversation>? conversations,
    int? sendMess,
  }) {
    return TabletConversationState(
        roomId: roomId ?? this.roomId,
        sendMess: sendMess ?? this.sendMess,
        conversations: conversations ?? this.conversations);
  }
}
