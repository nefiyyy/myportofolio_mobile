import 'package:json_annotation/json_annotation.dart';

part 'certification.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Certification {
  const Certification({
    required this.title,
    required this.issuer,
    required this.issuedAt,
    this.credentialUrl = '',
    this.thumbnail = '',
    this.id,
  });

  factory Certification.fromJson(Map<String, dynamic> json) =>
      _$CertificationFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;
  final String title;
  final String issuer;
  final String issuedAt;
  @JsonKey(defaultValue: '')
  final String credentialUrl;
  @JsonKey(defaultValue: '')
  final String thumbnail;

  Map<String, dynamic> toJson() => _$CertificationToJson(this);
}
