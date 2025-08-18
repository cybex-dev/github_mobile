import 'package:drift/drift.dart';

class LikedUsers extends Table {
  TextColumn get username => text()();
  TextColumn get avatarUrl => text()();
  TextColumn get type => text()();

  @override
  Set<Column> get primaryKey => {username};
}