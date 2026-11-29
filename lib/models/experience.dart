import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  Experience({
    this.id,
    required this.title,
    this.description = "",
    required this.category,
    this.starCount = 0,
    this.isStarred = false,
    this.starredByNames = const [],
  });

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;
  final String title;
  final String description;
  final String category;

  @JsonKey(includeToJson: false)
  final int starCount;

  @JsonKey(includeToJson: false)
  final bool isStarred;

  @JsonKey(includeToJson: false)
  final List<String> starredByNames;

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}
