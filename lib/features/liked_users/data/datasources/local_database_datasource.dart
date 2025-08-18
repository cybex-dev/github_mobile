import 'package:drift/drift.dart';
import 'package:github_mobile/core/enums/profile_type.dart';
import 'package:github_mobile/features/search/domain/entities/user_search_model/user_search_model.dart';

import '../../../../core/database/gh_database.dart';
import '../../../../core/entities/gh_response.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../../../injection_container.dart';

class LocalDatabaseDataSource {
  Future<GHResponse<List<UserSearchModel>>> getLikedUsers() async {
    final db = sl<GHDatabase>();
    return db
        .select(db.likedUsers)
        .get()
        .then((value) {
          final users = value
              .map(
                (e) => UserSearchModel(
                  username: e.username,
                  avatarUrl: e.avatarUrl,
                  type: ProfileType.values.firstWhere(
                    (type) => type.name == e.type,
                    orElse: () => ProfileType.user, // Default to 'user' if not found
                  ),
                ),
              )
              .toList(growable: true);
          return GHResponse.withBody(users);
        })
        .catchError((error) {
          throw DatabaseException(message: 'Failed to get liked users: $error');
        });
  }

  Future<GHResponse<bool>> addLikedUser(UserSearchModel model) async {
    final db = sl<GHDatabase>();
    return db
        .into(db.likedUsers)
        .insert(
          LikedUsersCompanion(
            username: Value(model.username),
            avatarUrl: Value(model.avatarUrl),
            type: Value(model.type.name),
          ),
        )
        .then((e) {
          return GHResponse.withBody(e != 0);
        })
        .catchError((error) {
          throw DatabaseException(message: 'Failed to add liked user: $error');
        });
  }

  Future<GHResponse<bool>> removeLikedUser(String username) async {
    final db = sl<GHDatabase>();
    final stmt = db.delete(db.likedUsers)..where((tbl) => tbl.username.equals(username));
    return stmt
        .go()
        .then((value) {
          return GHResponse.withBody(value != 0);
        })
        .catchError((e) {
          throw DatabaseException(message: 'Failed to remove liked user: $e');
        });
  }

  Future<GHResponse<bool>> isLiked(String username) async {
    final db = sl<GHDatabase>();
    final stmt = db.select(db.likedUsers)..where((tbl) => tbl.username.equals(username));
    return stmt
        .getSingleOrNull()
        .then((value) {
          return GHResponse.withBody(value != null);
        })
        .catchError((e) {
          throw DatabaseException(message: 'Failed to remove liked user: $e');
        });
  }
}
