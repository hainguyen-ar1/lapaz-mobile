// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

enum RegionType { jp, us, vn }

class StringRegion {
  final String jp;
  final String? us;
  final String? vn;
  StringRegion({
    required this.jp,
    this.us,
    this.vn,
  });
  static RegionType regiontype = RegionType.jp;
  RegionType get region => regiontype;

  String get text {
    switch (regiontype) {
      case RegionType.jp:
        return jp;
      case RegionType.us:
        return us ?? '';
      case RegionType.vn:
        return vn ?? '';
    }
  }

  StringRegion copyWith({
    String? jp,
    String? us,
    String? vn,
  }) {
    return StringRegion(
      jp: jp ?? this.jp,
      us: us ?? this.us,
      vn: vn ?? this.vn,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jp': jp,
      'us': us,
      'vn': vn,
    };
  }

  factory StringRegion.fromMap(Map<String, dynamic> map) {
    return StringRegion(
      jp: map['jp'] as String,
      us: map['us'] as String,
      vn: map['vn'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory StringRegion.fromJson(String source) =>
      StringRegion.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'StringRegion(jp: $jp, us: $us, vn: $vn)';

  @override
  bool operator ==(covariant StringRegion other) {
    if (identical(this, other)) return true;

    return other.jp == jp && other.us == us && other.vn == vn;
  }

  @override
  int get hashCode => jp.hashCode ^ us.hashCode ^ vn.hashCode;
}
