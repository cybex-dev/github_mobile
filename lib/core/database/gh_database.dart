import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p show join;
import 'package:path_provider/path_provider.dart';

import '../../features/liked_users/domain/entities/liked_users.dart';

part 'gh_database.g.dart';

@DriftDatabase(tables: [LikedUsers])
class GHDatabase extends _$GHDatabase {
  GHDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'app.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}