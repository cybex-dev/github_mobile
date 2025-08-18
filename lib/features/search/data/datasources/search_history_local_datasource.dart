import 'package:drift/drift.dart';
import 'package:github_mobile/core/entities/gh_response.dart';

import '../../../../core/database/gh_database.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../../../injection_container.dart';

class SearchHistoryLocalDataSource {
  Future<GHResponse<List<String>>> getSearchHistory() async {
    final db = sl<GHDatabase>();
    return db
        .select(db.searchHistoryModel)
        .get()
        .then((value) {
          final searches = value.map((e) => e.query).toList(growable: true);
          return GHResponse.withBody(searches);
        })
        .catchError((error) {
          throw DatabaseException(message: 'Failed to get previous searches: $error');
        });
  }

  Future<GHResponse<bool>> saveSearchQuery(String query) async {
    final db = sl<GHDatabase>();
    return db
        .into(db.searchHistoryModel)
        .insert(
          SearchHistoryModelCompanion(
            query: Value(query),
          ),
        )
        .then((e) {
          return GHResponse.withBody(e != 0);
        })
        .catchError((error) {
          throw DatabaseException(message: 'Failed to add search: $error');
        });
  }

  Future<GHResponse<bool>> removeSearchQuery(String query) async {
    final db = sl<GHDatabase>();
    final stmt = db.delete(db.searchHistoryModel)..where((tbl) => tbl.query.equals(query));
    return stmt
        .go()
        .then((value) {
          return GHResponse.withBody(value != 0);
        })
        .catchError((e) {
          throw DatabaseException(message: 'Failed to remove search: $e');
        });
  }
}
