// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookingModel _$BookingModelFromJson(Map<String, dynamic> json) => BookingModel(
      id: json['id'] as String,
      roomNo: json['roomNo'] as String,
      guestName: json['guestName'] as String,
      date: DateTime.parse(json['date'] as String),
      status: json['status'] as String,
      details: json['details'] as String,
    );

Map<String, dynamic> _$BookingModelToJson(BookingModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'roomNo': instance.roomNo,
      'guestName': instance.guestName,
      'date': instance.date.toIso8601String(),
      'status': instance.status,
      'details': instance.details,
    };
