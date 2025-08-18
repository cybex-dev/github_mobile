import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/api/github/github_api_client.dart';
import '../../../../core/api/github/models/github_query_params.dart';
import '../../../../core/const/const.dart';
import '../../../../core/entities/gh_response.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/repository/repository_model.dart';
import '../../domain/entities/user_account/user_account_model.dart';

class UserRemoteDataSource {
  final GithubApiClient githubApiClient;

  const UserRemoteDataSource({required this.githubApiClient});

  Future<GHResponse<UserAccountModel>> getUser(String username) async {
    try {
      final response = await githubApiClient.getUserProfile(username);
      return response;
    } catch (e) {
      return GHResponse.withError(errMessage: 'Failed to get user profile for "$username": $e');
    }
  }

  Future<GHResponse<List<RepositoryModel>>> getRepositories(String username, {required int perPage, required int page}) async {
    try {
      final params = GitHubQueryParams(query: username, page: page, perPage: perPage);
      final response = await githubApiClient.getUserRepos(params);
      return response;
    } catch (e) {
      return GHResponse.withError(errMessage: 'Failed to get repositories for user "$username": $e');
    }
  }
}
