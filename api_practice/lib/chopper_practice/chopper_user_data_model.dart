import 'package:json_annotation/json_annotation.dart';

part 'chopper_user_data_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ChopperUserDataModel {
  final int? page;

  @JsonKey(name: 'per_page')
  final int? perPage;

  final int? total;

  @JsonKey(name: 'total_pages')
  final int? totalPages;

  final List<Data>? data;
  final Support? support;

  ChopperUserDataModel({
    this.page,
    this.perPage,
    this.total,
    this.totalPages,
    this.data,
    this.support,
  });

  factory ChopperUserDataModel.fromJson(Map<String, dynamic> json) =>
      _$ChopperUserDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChopperUserDataModelToJson(this);
}

@JsonSerializable()
class Data {
  final int? id;
  final String? email;

  @JsonKey(name: 'first_name')
  final String? firstName;

  @JsonKey(name: 'last_name')
  final String? lastName;

  final String? avatar;

  Data({this.id, this.email, this.firstName, this.lastName, this.avatar});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class Support {
  final String? url;
  final String? text;

  Support({this.url, this.text});

  factory Support.fromJson(Map<String, dynamic> json) =>
      _$SupportFromJson(json);

  Map<String, dynamic> toJson() => _$SupportToJson(this);
}
