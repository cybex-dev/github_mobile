import 'dart:convert';

import 'package:github_mobile/core/api/api_client.dart';
import 'package:github_mobile/core/api/github/github_api_client.dart';
import 'package:github_mobile/core/api/github/models/github_query_params.dart';
import 'package:http/http.dart' as http;

import '../../../../core/const/const.dart';
import '../../../../core/entities/gh_response.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/user_search_model_response/user_search_model_response.dart';

class SearchRemoteDataSource {
  final GithubApiClient githubApiClient;

  SearchRemoteDataSource({required this.githubApiClient});

  Future<GHResponse<UserSearchModelResponse>> searchProfiles(String query, {required int page, required int perPage}) async {
    try {
      final params = GitHubQueryParams(query: query, page: page, perPage: perPage);
      final response = await githubApiClient.searchUsers(params);
      return response;
    } catch (e) {
      return GHResponse.withError(errMessage: 'Failed to search users: $e');
    }
  }
}
