import 'package:flutter_test/flutter_test.dart';
import 'package:project/models/profile.dart';

void main() {
  group('Profile Model Tests', () {
    test('Profile should be created from valid JSON', () {
      final json = {
        'id': '1',
        'name': 'John Doe',
        'age': 30,
        'imageUrl': 'https://example.com/image.jpg',
        'shortBio': 'Short bio text',
        'fullBio': 'Full bio text here',
        'interests': ['Flutter', 'Dart', 'Mobile Development'],
      };

      final profile = Profile.fromJson(json);

      expect(profile.id, '1');
      expect(profile.name, 'John Doe');
      expect(profile.age, 30);
      expect(profile.imageUrl, 'https://example.com/image.jpg');
      expect(profile.shortBio, 'Short bio text');
      expect(profile.fullBio, 'Full bio text here');
      expect(profile.interests.length, 3);
      expect(profile.interests, contains('Flutter'));
    });

    test('Profile should handle missing fields with defaults', () {
      final json = <String, dynamic>{};

      final profile = Profile.fromJson(json);

      expect(profile.id, '');
      expect(profile.name, '');
      expect(profile.age, 0);
      expect(profile.imageUrl, '');
      expect(profile.shortBio, '');
      expect(profile.fullBio, '');
      expect(profile.interests, isEmpty);
    });

    test('Profile should convert to JSON correctly', () {
      final profile = Profile(
        id: '1',
        name: 'Jane Doe',
        age: 25,
        imageUrl: 'https://example.com/jane.jpg',
        shortBio: 'Short bio',
        fullBio: 'Full bio',
        interests: ['Design', 'UI/UX'],
      );

      final json = profile.toJson();

      expect(json['id'], '1');
      expect(json['name'], 'Jane Doe');
      expect(json['age'], 25);
      expect(json['imageUrl'], 'https://example.com/jane.jpg');
      expect(json['shortBio'], 'Short bio');
      expect(json['fullBio'], 'Full bio');
      expect(json['interests'], ['Design', 'UI/UX']);
    });
  });
}

