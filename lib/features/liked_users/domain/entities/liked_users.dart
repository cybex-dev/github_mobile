import 'package:drift/drift.dart';

import '../../../../core/enums/profile_type.dart';

class LikedUsers extends Table {
  TextColumn get username => text()();
  TextColumn get avatarUrl => text()();
  TextColumn get type => text()();

  @override
  Set<Column> get primaryKey => {username};
}