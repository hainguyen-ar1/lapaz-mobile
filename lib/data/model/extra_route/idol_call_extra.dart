// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class IdolCallExtra {
  final String channelName;
  final String agoraToken;
  final String tabletId;
  final String tabletName;
  IdolCallExtra({
    required this.channelName,
    required this.agoraToken,
    required this.tabletId,
    required this.tabletName,
  });

  IdolCallExtra copyWith({
    String? channelName,
    String? agoraToken,
    String? tabletId,
    String? tabletName,
  }) {
    return IdolCallExtra(
      channelName: channelName ?? this.channelName,
      agoraToken: agoraToken ?? this.agoraToken,
      tabletId: tabletId ?? this.tabletId,
      tabletName: tabletName ?? this.tabletName,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelName': channelName,
      'agoraToken': agoraToken,
      'tabletId': tabletId,
      'tabletName': tabletName,
    };
  }

  factory IdolCallExtra.fromMap(Map<String, dynamic> map) {
    return IdolCallExtra(
      channelName: map['channelName'] as String,
      agoraToken: map['agoraToken'] as String,
      tabletId: map['tabletId'] as String,
      tabletName: map['tabletName'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory IdolCallExtra.fromJson(String source) =>
      IdolCallExtra.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'IdolCallExtra(channelName: $channelName, agoraToken: $agoraToken, tabletId: $tabletId, tabletName: $tabletName)';
  }

  @override
  bool operator ==(covariant IdolCallExtra other) {
    if (identical(this, other)) return true;

    return other.channelName == channelName &&
        other.agoraToken == agoraToken &&
        other.tabletId == tabletId &&
        other.tabletName == tabletName;
  }

  @override
  int get hashCode {
    return channelName.hashCode ^
        agoraToken.hashCode ^
        tabletId.hashCode ^
        tabletName.hashCode;
  }
}
