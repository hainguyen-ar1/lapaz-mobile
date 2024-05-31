// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
      id: (json['id'] as num?)?.toInt(),
      nickName: json['name'] as String?,
      email: json['email'] as String?,
      birthday: json['date_of_birth'] as String?,
      gender: $enumDecodeNullable(_$GenderEnumMap, json['gender']),
      avatarPath: json['image'] as String?,
      selfIntroduction: json['self_introduction'] as String?,
      point: (json['points'] as num?)?.toInt(),
      callSetting: json['call_setting'] as bool?,
      activeStatus: json['active_status'] as bool?,
      callStatus: json['call_status'] as bool?,
      hobbies:
          (json['hobbies'] as List<dynamic>?)?.map((e) => e as String).toList(),
      favoritedManga: (json['favorited_manga'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      favoritedFood: (json['favorited_food'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      favoritedCharacteristic:
          (json['favorited_characteristic'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList(),
    );

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.nickName,
      'email': instance.email,
      'date_of_birth': instance.birthday,
      'gender': _$GenderEnumMap[instance.gender],
      'image': instance.avatarPath,
      'self_introduction': instance.selfIntroduction,
      'points': instance.point,
      'call_setting': instance.callSetting,
      'active_status': instance.activeStatus,
      'call_status': instance.callStatus,
      'hobbies': instance.hobbies,
      'favorited_manga': instance.favoritedManga,
      'favorited_food': instance.favoritedFood,
      'favorited_characteristic': instance.favoritedCharacteristic,
    };

const _$GenderEnumMap = {
  Gender.women: 'women',
  Gender.men: 'men',
};
