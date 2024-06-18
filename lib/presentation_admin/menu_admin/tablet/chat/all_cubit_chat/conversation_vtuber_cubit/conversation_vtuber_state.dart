part of 'conversation_vtuber_cubit.dart';

class ConversationVtuberState extends Equatable {
  final int roomId;
  final List<ItemConversation> conversations;
  final int sendMess;
  const ConversationVtuberState({
    required this.roomId,
    required this.conversations,
    required this.sendMess,
  });

  @override
  List<Object> get props => [roomId, conversations, sendMess];

  ConversationVtuberState copyWith({
    int? roomId,
    List<ItemConversation>? conversations,
    int? sendMess,
  }) {
    return ConversationVtuberState(
      roomId: roomId ?? this.roomId,
      conversations: conversations ?? this.conversations,
      sendMess: sendMess ?? this.sendMess,
    );
  }
}
