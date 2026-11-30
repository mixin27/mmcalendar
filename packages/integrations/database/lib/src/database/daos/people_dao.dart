import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/people_table.dart';

part 'people_dao.g.dart';

@DriftAccessor(tables: [People])
class PeopleDao extends DatabaseAccessor<AppDatabase> with _$PeopleDaoMixin {
  PeopleDao(super.db);

  /// Everyone, by name.
  Stream<List<PersonRow>> watchAll() =>
      (select(people)..orderBy([
            (p) => OrderingTerm.asc(p.name.collate(Collate.noCase)),
            (p) => OrderingTerm.asc(p.id),
          ]))
          .watch();

  Future<List<PersonRow>> all() => select(people).get();

  Stream<PersonRow?> watchOne(int id) =>
      (select(people)..where((p) => p.id.equals(id))).watchSingleOrNull();

  Future<int> add(PeopleCompanion person) => into(people).insert(person);

  Future<void> change(int id, PeopleCompanion person) =>
      (update(people)..where((p) => p.id.equals(id))).write(person);

  Future<void> remove(int id) =>
      (delete(people)..where((p) => p.id.equals(id))).go();
}
