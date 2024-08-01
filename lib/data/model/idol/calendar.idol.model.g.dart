// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar.idol.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CalendarIdolModel _$CalendarIdolModelFromJson(Map<String, dynamic> json) =>
    CalendarIdolModel(
      id: (json['id'] as num?)?.toInt(),
      restaurantId: json['restaurantId'] as String?,
      restaurantName: json['restaurantName'] as String?,
      startDate: json['startDate'] as String?,
      endDate: json['endDate'] as String?,
      status: $enumDecodeNullable(_$TypeCalendarIdolEnumMap, json['status']),
    );

Map<String, dynamic> _$CalendarIdolModelToJson(CalendarIdolModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'restaurantId': instance.restaurantId,
      'restaurantName': instance.restaurantName,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'status': _$TypeCalendarIdolEnumMap[instance.status],
    };

const _$TypeCalendarIdolEnumMap = {
  TypeCalendarIdol.booked: 'booked',
  TypeCalendarIdol.completed: 'completed',
  TypeCalendarIdol.started: 'started',
  TypeCalendarIdol.notYetCompleted: 'notYetCompleted',
  TypeCalendarIdol.cancelled: 'cancelled',
};
