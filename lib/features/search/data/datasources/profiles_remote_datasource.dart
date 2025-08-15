import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/const/const.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/github_profile.dart' show GitHubProfile;

class ProfilesRemoteDataSource {
  Future<List<GitHubProfile>> searchProfiles(String query) async {
    final request = Uri.https(githubApiBaseUrl, '/search/users', {'q': query});
    final response = await http.get(
      request,
      headers: <String, String>{'Accept': 'application/vnd.github+json'},
    );

    if (response.statusCode == 200) {
      //Fetch Job Source data
      final jsonBody = jsonDecode(response.body);
      if (jsonBody['items'] == null || jsonBody['items'] is! List) {
        return [];
      }
      final profiles = (jsonBody['items'] as List)
          .map((item) => GitHubProfile.fromJson(item))
          .toList();

      //Return Job Source
      return profiles;
    } else {
      throw ServerException(
        message: 'Could not search profiles with query: $query',
        statusCode: response.statusCode,
      );
    }
  }
}
