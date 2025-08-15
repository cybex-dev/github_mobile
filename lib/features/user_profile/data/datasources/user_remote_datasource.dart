import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../../core/const/const.dart';
import '../../../../core/entities/gh_response.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/gh_profile/gh_profile.dart';
import '../../domain/entities/gh_repo/gh_repo.dart';

class UserRemoteDataSource {
  Future<GHResponse<GHProfile>> getUser(String username) async {
    final response = await http.get(
      Uri.https(githubApiBaseUrl, '/users/$username'),
      headers: <String, String>{'Accept': 'application/vnd.github+json'},
    );

    if (response.statusCode == 200) {
      final jsonBody = jsonDecode(response.body);
      final userSearchModel = GHProfile.fromJson(jsonBody);

      //Return Job Source
      return GHResponse.withBody(userSearchModel);
    } else {
      throw ServerException(
        message: 'Could not find a profile with name: $username',
        statusCode: response.statusCode,
      );
    }
  }

  Future<GHResponse<List<GHRepo>>> getRepositories(String username, {int? perPage, int? page}) async {
    final queryParams = {
      if (page != null) 'page': page.toString(),
      if (perPage != null) 'per_page': perPage.toString(),
    };
    final request = Uri.https(githubApiBaseUrl, '/users/$username/repos', queryParams);
    final response = await http.get(
      request,
      headers: <String, String>{'Accept': 'application/vnd.github+json'},
    );

    if (response.statusCode == 200) {
      final jsonBody = jsonDecode(response.body);
      final reposList = (jsonBody as List).map((repo) => GHRepo.fromJson(repo)).toList();

      return GHResponse.withBody(reposList);
    } else {
      throw ServerException(
        message: 'Could not find repositories for user: $username',
        statusCode: response.statusCode,
      );
    }
  }
}
