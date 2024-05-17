// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/enum/enum.dart';

part 'user.model.g.dart';

@JsonSerializable()
class UserModel {
  @JsonKey(name: 'id')
  final int? id;

  @JsonKey(name: 'name')
  final String? nickName;

  @JsonKey(name: 'email')
  final String? email;

  @JsonKey(name: 'date_of_birth')
  final String? birthday;

  @JsonKey(name: 'gender')
  final Gender? gender;

  @JsonKey(name: 'image')
  final String? avatarPath;

  @JsonKey(name: 'self_introduction')
  final String? selfIntroduction;

  @JsonKey(name: 'points')
  final int? point;

  @JsonKey(name: 'call_setting')
  final bool? callSetting;

  @JsonKey(name: 'active_status')
  final bool? activeStatus;

  @JsonKey(name: 'call_status')
  final bool? callStatus;

  @JsonKey(name: 'hobbies')
  final List<String>? hobbies;

  @JsonKey(name: 'favorited_manga')
  final List<String>? favoritedManga;

  @JsonKey(name: 'favorited_food')
  final List<String>? favoritedFood;

  @JsonKey(name: 'favorited_characteristic')
  final List<String>? favoritedCharacteristic;

  const UserModel({
    this.id,
    this.nickName,
    this.email,
    this.birthday,
    this.gender,
    this.avatarPath,
    this.selfIntroduction,
    this.point,
    this.callSetting,
    this.activeStatus,
    this.callStatus,
    this.hobbies,
    this.favoritedManga,
    this.favoritedFood,
    this.favoritedCharacteristic,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  UserModel copyWith({
    int? id,
    String? nickName,
    String? email,
    String? birthday,
    Gender? gender,
    String? avatarPath,
    String? selfIntroduction,
    int? point,
    bool? callSetting,
    bool? activeStatus,
    bool? callStatus,
    List<String>? hobbies,
    List<String>? favoritedManga,
    List<String>? favoritedFood,
    List<String>? favoritedCharacteristic,
  }) {
    return UserModel(
      id: id ?? this.id,
      nickName: nickName ?? this.nickName,
      email: email ?? this.email,
      birthday: birthday ?? this.birthday,
      gender: gender ?? this.gender,
      avatarPath: avatarPath ?? this.avatarPath,
      selfIntroduction: selfIntroduction ?? this.selfIntroduction,
      point: point ?? this.point,
      callSetting: callSetting ?? this.callSetting,
      activeStatus: activeStatus ?? this.activeStatus,
      callStatus: callStatus ?? this.callStatus,
      hobbies: hobbies ?? this.hobbies,
      favoritedManga: favoritedManga ?? this.favoritedManga,
      favoritedFood: favoritedFood ?? this.favoritedFood,
      favoritedCharacteristic:
          favoritedCharacteristic ?? this.favoritedCharacteristic,
    );
  }
}
