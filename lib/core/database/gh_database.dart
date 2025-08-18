import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p show join;
import 'package:path_provider/path_provider.dart';

import '../../features/liked_users/domain/entities/liked_users.dart';
import '../../features/search/domain/entities/search_history_model/search_history_model.dart';

part 'gh_database.g.dart';

@DriftDatabase(tables: [LikedUsers, SearchHistoryModel])
class GHDatabase extends _$GHDatabase {
  GHDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from == 1) {
        // Add any migration logic here if needed
        await m.create(searchHistoryModel);
      } else if (from == 2) {
        await m.drop(searchHistoryModel);
        await m.create(searchHistoryModel);
      }
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'app.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}