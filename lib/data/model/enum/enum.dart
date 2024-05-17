import 'package:json_annotation/json_annotation.dart';

enum Gender {
  @JsonValue("women")
  women('女性'),
  @JsonValue("men")
  men('男性'),
  ;

  final String text;

  const Gender(this.text);
}

extension GetName on Gender {
  String get name {
    switch (this) {
      case Gender.women:
        return "women";
      case Gender.men:
        return "men";
      default:
        return "";
    }
  }
}

enum SnsLogin {
  @JsonValue("Gmail")
  gmail("Gmail"),
  @JsonValue("Line")
  line("Line"),
  @JsonValue("Facebook")
  facebook("Facebook"),
  @JsonValue("Twitter")
  twitter("Twitter"),
  ;

  final String text;
  const SnsLogin(this.text);
}

enum NotifyStatus {
  @JsonValue("有効")
  valid,
  @JsonValue("無効")
  invalid,
}

enum Type {
  @JsonValue("chat")
  chat,
  @JsonValue("call")
  call,
  @JsonValue("images")
  images,
}

enum MessageType {
  @JsonValue("text")
  text,
  @JsonValue("audio")
  audio,
  @JsonValue("image")
  image
}

enum ResponseStatus {
  success('success'),
  error('error'),
  ;

  final String value;

  const ResponseStatus(this.value);
}

enum MessageSendBy {
  idol('idol'),
  user('user'),
  ;

  final String value;

  const MessageSendBy(this.value);
}

enum TypeLoginSns {
  login('login'),
  register('register'),
  ;

  final String value;

  const TypeLoginSns(this.value);
}

enum TypeComment {
  chat('chat'),
  noti('noti'),
  ;

  final String value;
  const TypeComment(this.value);
}

enum CallType { voiceCall, videoCall }

String callTypeText(CallType type) {
  switch (type) {
    case CallType.voiceCall:
      return "voice_call";
    case CallType.videoCall:
      return "video_call";
  }
}

extension GetTextCallType on CallType {
  String get text {
    switch (this) {
      case CallType.voiceCall:
        return 'voice_call';
      case CallType.videoCall:
        return 'video_call';
    }
  }
}
