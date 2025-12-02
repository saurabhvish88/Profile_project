import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/profile.dart';

class ProfileService {
  static const String _assetsPath = 'assets/profiles.json';

  Future<List<Profile>> loadProfiles() async {
    try {
      final String jsonString = await rootBundle.loadString(_assetsPath);
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      
      if (jsonData['profiles'] == null) {
        throw Exception('Invalid JSON format: missing profiles key');
      }

      final List<dynamic> profilesList = jsonData['profiles'] as List<dynamic>;
      return profilesList
          .map((profileJson) => Profile.fromJson(profileJson as Map<String, dynamic>))
          .toList();
    } on FormatException catch (e) {
      throw Exception('Failed to parse JSON: ${e.message}');
    } on PlatformException catch (e) {
      throw Exception('Failed to load asset: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error loading profiles: $e');
    }
  }
}

