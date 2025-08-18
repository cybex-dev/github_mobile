import 'package:github_mobile/core/api/github/models/github_query_params.dart';
import 'package:github_mobile/core/const/env.dart';
import 'package:github_mobile/core/entities/gh_response.dart';
import 'package:github_mobile/features/search/domain/entities/user_search_model/user_search_model.dart';
import 'package:github_mobile/features/search/domain/entities/user_search_model_response/user_search_model_response.dart';
import 'package:github_mobile/features/user_profile/domain/entities/repository/repository_model.dart';
import 'package:github_mobile/features/user_profile/domain/entities/user_account/user_account_model.dart';

import '../api_client.dart';

class GithubApiClient extends ApiClient {
  static const String _baseUrl = 'https://api.github.com';

  GithubApiClient() : super(_baseUrl) {
    final authToken = getGitHubAuthToken();
    setHeaders({
      'X-GitHub-Api-Version': '2022-11-28',
      if (authToken.isNotEmpty) 'Authorization': 'Bearer $authToken',
    });
  }

  Future<GHResponse<UserSearchModelResponse>> searchUsers(GitHubQueryParams params) async {
    try {
      final json = await get('/search/users', queryParams: params.toJson());
      final model = UserSearchModelResponse.fromJson(json);
      return GHResponse.withBody(model);
    } catch (e) {
      return GHResponse.withError(errMessage: 'Failed to search users "${params.query}": $e');
    }
  }

  Future<GHResponse<UserAccountModel>> getUserProfile(String username) async {
    try {
      final json = await get('/users/$username');
      final model = UserAccountModel.fromJson(json);
      return GHResponse.withBody(model);
    } catch (e) {
      return GHResponse.withError(errMessage: 'Failed to get user "${username}". $e');
    }
  }

  Future<GHResponse<List<RepositoryModel>>> getUserRepos(GitHubQueryParams params) async {
    try {
      final json = await get('/users/${params.query}/repos', queryParams: params.toJson());
      final repos = (json as List).map((item) => RepositoryModel.fromJson(item)).toList();
      return GHResponse.withBody(repos);
    } catch (e) {
      return GHResponse.withError(errMessage: 'Failed to get repositories for user "${params.query}": $e');
    }
  }
}
