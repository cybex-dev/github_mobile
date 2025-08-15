import 'dart:convert';

import 'package:github_mobile/core/entities/gh_response.dart';
import 'package:github_mobile/core/entities/gh_user_search_model.dart';
import 'package:http/http.dart' as http;

import '../../../../core/const/const.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/github_profile.dart' show GitHubProfile;

class ProfilesRemoteDataSource {
  Future<GHResponse<GHUserSearchModel>> searchProfiles(String query, {int? page, int? perPage}) async {
    final queryParams = {
      'q': query,
      if (page != null) 'page': page.toString(),
      if (perPage != null) 'per_page': perPage.toString(),
    };
    final request = Uri.https(githubApiBaseUrl, '/search/users', queryParams);
    final response = await http.get(
      request,
      headers: <String, String>{'Accept': 'application/vnd.github+json'},
    );

    if (response.statusCode == 200) {

      //Fetch Job Source data
      final jsonBody = jsonDecode(response.body);
      final userSearchModel = GHUserSearchModel.fromJson(jsonBody);

      //Return Job Source
      return GHResponse.withBody(userSearchModel);
    } else {
      throw ServerException(
        message: 'Could not search profiles with query: $query',
        statusCode: response.statusCode,
      );
    }
  }
}
