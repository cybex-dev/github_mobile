import 'package:drift/drift.dart';

class SearchHistoryModel extends Table {
  TextColumn get query => text()();

  @override
  Set<Column> get primaryKey => {query};
}