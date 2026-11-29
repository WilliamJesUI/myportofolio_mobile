import 'package:json_annotation/json_annotation.dart';

part 'achievement.g.dart';

/// Portfolio achievement synchronized with the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Achievement {
  const Achievement({
    required this.name,
    required this.description,
    this.thumbnail,
    this.flameCount = 0,
    this.isFlamed = false,
    this.flamedByNames = "",
    this.id,
  });

  factory Achievement.fromJson(Map<String, dynamic> json) =>
      _$AchievementFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;
  final String name;
  final String description;
  final String? thumbnail;

  @JsonKey(includeToJson: false)
  final int flameCount;

  @JsonKey(includeToJson: false)
  final bool isFlamed;

  @JsonKey(includeToJson: false)
  final String flamedByNames;

  Map<String, dynamic> toJson() => _$AchievementToJson(this);
}
