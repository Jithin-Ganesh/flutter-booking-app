import 'package:json_annotation/json_annotation.dart';
part 'booking_model.g.dart';
@JsonSerializable()
class BookingModel {
  @JsonKey(name: "id")
  String id;
  @JsonKey(name: "roomNo")
  String roomNo;
  @JsonKey(name: "guestName")
  String guestName;
  @JsonKey(name: "date")
  DateTime date;
  @JsonKey(name: "status")
  String status;
  @JsonKey(name: "details")
  String details;

  BookingModel({
    required this.id,
    required this.roomNo,
    required this.guestName,
    required this.date,
    required this.status,
    required this.details,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) => _$BookingModelFromJson(json);

  Map<String, dynamic> toJson() => _$BookingModelToJson(this);
}