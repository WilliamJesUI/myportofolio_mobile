import 'package:json_annotation/json_annotation.dart';

part 'project.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Project {
  Project({
    this.id,
    required this.name,
    this.description = "",
    this.thumbnail = "",
    this.downloadUrl = "",
  });

  @JsonKey(includeToJson: false)
  final String? id;

  final String name;
  final String description;
  final String? thumbnail;
  final String? downloadUrl;

  factory Project.fromJson(Map<String, dynamic> json) =>
      _$ProjectFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectToJson(this);
}
