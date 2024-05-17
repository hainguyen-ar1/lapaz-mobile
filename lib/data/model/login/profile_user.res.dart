// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:lapaz/data/model/base_service_model/enum_base.dart';
import 'package:lapaz/data/model/base_service_model/get_status_res.dart';
import 'package:lapaz/data/model/login/user.model.dart';

class ProfileUser {
  final String? status;
  final String? message;
  final DataProfile? data;
  ProfileUser({
    this.status,
    this.message,
    this.data,
  });

  ProfileUser copyWith({
    String? status,
    String? message,
    DataProfile? data,
  }) {
    return ProfileUser(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  StatusRes get statusRes => getStatusRes(status: status);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status': status,
      'message': message,
      'data': data?.toMap(),
    };
  }

  factory ProfileUser.fromMap(Map<String, dynamic> map) {
    return ProfileUser(
      status: map['status'] != null ? map['status'] as String : null,
      message: map['message'] != null ? map['message'] as String : null,
      data: map['data'] != null
          ? DataProfile.fromMap(map['data'] as Map<String, dynamic>)
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ProfileUser.fromJson(String source) =>
      ProfileUser.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'ProfileUser(status: $status, message: $message, data: $data)';

  @override
  bool operator ==(covariant ProfileUser other) {
    if (identical(this, other)) return true;

    return other.status == status &&
        other.message == message &&
        other.data == data;
  }

  @override
  int get hashCode => status.hashCode ^ message.hashCode ^ data.hashCode;
}

class DataProfile {
  final int? user_id;
  final UserModel? user;
  DataProfile({
    this.user_id,
    this.user,
  });

  DataProfile copyWith({
    int? user_id,
    UserModel? user,
  }) {
    return DataProfile(
      user_id: user_id ?? this.user_id,
      user: user ?? this.user,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'user_id': user_id,
      'user': user?.toJson(),
    };
  }

  factory DataProfile.fromMap(Map<String, dynamic> map) {
    return DataProfile(
      user_id: map['user_id'] != null ? map['user_id'] as int : null,
      user: map['user'] != null
          ? UserModel.fromJson(map['user'] as Map<String, dynamic>)
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory DataProfile.fromJson(String source) =>
      DataProfile.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'DataProfile(user_id: $user_id, user: $user)';

  @override
  bool operator ==(covariant DataProfile other) {
    if (identical(this, other)) return true;

    return other.user_id == user_id && other.user == user;
  }

  @override
  int get hashCode => user_id.hashCode ^ user.hashCode;
}

class UserData {
  final int? id;
  final String? email;
  final String? name;
  final String? date_of_birth;
  final List<String>? hobbies;
  final List<String>? favorited_manga;
  final List<String>? favorited_food;
  final List<String>? favorited_characteristic;
  final String? gender;
  final bool? call_setting;
  final String? self_introduction;
  final int? points;
  final String? call_status;
  final bool? active_status;
  final String? firebase_token;
  final String? image;
  UserData({
    this.id,
    this.email,
    this.name,
    this.date_of_birth,
    this.hobbies,
    this.favorited_manga,
    this.favorited_food,
    this.favorited_characteristic,
    this.gender,
    this.call_setting,
    this.self_introduction,
    this.points,
    this.call_status,
    this.active_status,
    this.firebase_token,
    this.image,
  });

  UserData copyWith({
    int? id,
    String? email,
    String? name,
    String? date_of_birth,
    List<String>? hobbies,
    List<String>? favorited_manga,
    List<String>? favorited_food,
    List<String>? favorited_characteristic,
    String? gender,
    bool? call_setting,
    String? self_introduction,
    int? points,
    String? call_status,
    bool? active_status,
    String? firebase_token,
    String? image,
  }) {
    return UserData(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      date_of_birth: date_of_birth ?? this.date_of_birth,
      hobbies: hobbies ?? this.hobbies,
      favorited_manga: favorited_manga ?? this.favorited_manga,
      favorited_food: favorited_food ?? this.favorited_food,
      favorited_characteristic:
          favorited_characteristic ?? this.favorited_characteristic,
      gender: gender ?? this.gender,
      call_setting: call_setting ?? this.call_setting,
      self_introduction: self_introduction ?? this.self_introduction,
      points: points ?? this.points,
      call_status: call_status ?? this.call_status,
      active_status: active_status ?? this.active_status,
      firebase_token: firebase_token ?? this.firebase_token,
      image: image ?? this.image,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'email': email,
      'name': name,
      'date_of_birth': date_of_birth,
      'hobbies': hobbies,
      'favorited_manga': favorited_manga,
      'favorited_food': favorited_food,
      'favorited_characteristic': favorited_characteristic,
      'gender': gender,
      'call_setting': call_setting,
      'self_introduction': self_introduction,
      'points': points,
      'call_status': call_status,
      'active_status': active_status,
      'firebase_token': firebase_token,
      'image': image,
    };
  }

  factory UserData.fromMap(Map<String, dynamic> map) {
    return UserData(
      id: map['id'] != null ? map['id'] as int : null,
      email: map['email'] != null ? map['email'] as String : null,
      name: map['name'] != null ? map['name'] as String : null,
      date_of_birth:
          map['date_of_birth'] != null ? map['date_of_birth'] as String : null,
      hobbies: map['hobbies'] != null
          ? List<String>.from((map['hobbies'] as List<dynamic>))
          : null,
      favorited_manga: map['favorited_manga'] != null
          ? List<String>.from((map['favorited_manga'] as List<dynamic>))
          : null,
      favorited_food: map['favorited_food'] != null
          ? List<String>.from((map['favorited_food'] as List<dynamic>))
          : null,
      favorited_characteristic: map['favorited_characteristic'] != null
          ? List<String>.from(
              (map['favorited_characteristic'] as List<dynamic>))
          : null,
      gender: map['gender'] != null ? map['gender'] as String : null,
      call_setting:
          map['call_setting'] != null ? map['call_setting'] as bool : null,
      self_introduction: map['self_introduction'] != null
          ? map['self_introduction'] as String
          : null,
      points: map['points'] != null ? map['points'] as int : null,
      call_status:
          map['call_status'] != null ? map['call_status'] as String : null,
      active_status:
          map['active_status'] != null ? map['active_status'] as bool : null,
      firebase_token: map['firebase_token'] != null
          ? map['firebase_token'] as String
          : null,
      image: map['image'] != null ? map['image'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserData.fromJson(String source) =>
      UserData.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UserData(id: $id, email: $email, name: $name, date_of_birth: $date_of_birth, hobbies: $hobbies, favorited_manga: $favorited_manga, favorited_food: $favorited_food, favorited_characteristic: $favorited_characteristic, gender: $gender, call_setting: $call_setting, self_introduction: $self_introduction, points: $points, call_status: $call_status, active_status: $active_status, firebase_token: $firebase_token, image: $image)';
  }

  @override
  bool operator ==(covariant UserData other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.email == email &&
        other.name == name &&
        other.date_of_birth == date_of_birth &&
        listEquals(other.hobbies, hobbies) &&
        listEquals(other.favorited_manga, favorited_manga) &&
        listEquals(other.favorited_food, favorited_food) &&
        listEquals(other.favorited_characteristic, favorited_characteristic) &&
        other.gender == gender &&
        other.call_setting == call_setting &&
        other.self_introduction == self_introduction &&
        other.points == points &&
        other.call_status == call_status &&
        other.active_status == active_status &&
        other.firebase_token == firebase_token &&
        other.image == image;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        email.hashCode ^
        name.hashCode ^
        date_of_birth.hashCode ^
        hobbies.hashCode ^
        favorited_manga.hashCode ^
        favorited_food.hashCode ^
        favorited_characteristic.hashCode ^
        gender.hashCode ^
        call_setting.hashCode ^
        self_introduction.hashCode ^
        points.hashCode ^
        call_status.hashCode ^
        active_status.hashCode ^
        firebase_token.hashCode ^
        image.hashCode;
  }
}
