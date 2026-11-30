import 'package:flutter_test/flutter_test.dart';
import 'package:myportofolio_mobile/models/experience.dart';

void main() {
  test('Experience.fromJson parses the server JSON', () {
    final experience = Experience.fromJson({
      'id': 'abc',
      'title': 'Teaching Assistant IDS',
      'description': 'Teach students.',
      'category': 'full-time',
      'star_count': 2,
      'is_starred': false,
      'starred_by_names': 'ann, bob',
    });

    expect(experience.title, 'Teaching Assistant IDS');
    expect(experience.starCount, 2);
    expect(experience.starredByNames, 'ann, bob');
  });

  test('Experience.toJson omits server-owned fields', () {
    final experience = Experience(
      title: 'New',
      description: 'Desc',
      category: 'internship',
    );

    final json = experience.toJson();

    expect(json['title'], 'New');
    expect(json.containsKey('id'), isFalse);
    expect(json.containsKey('star_count'), isFalse);
  });
}
