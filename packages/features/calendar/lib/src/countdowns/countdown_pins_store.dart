import 'package:integrations_database/integrations_database.dart';
import 'package:shared_core/shared_core.dart';

/// Countdown pins kept in the app database.
class CountdownPinsStore implements CountdownPinsPort {
  CountdownPinsStore(this._dao, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final CountdownPinsDao _dao;
  final DateTime Function() _clock;

  static CountdownPin? _pin(CountdownPinRow row) =>
      switch (CountdownPinKind.fromName(row.kind)) {
        final kind? => CountdownPin(
          kind: kind,
          ref: row.ref,
          createdAt: row.createdAt,
        ),
        null => null,
      };

  @override
  Stream<List<CountdownPin>> watchPins() =>
      _dao.watchAll().map((rows) => [...rows.map(_pin).nonNulls]);

  Future<List<CountdownPin>> all() async => [
    ...(await _dao.all()).map(_pin).nonNulls,
  ];

  @override
  Future<void> pin(CountdownPinKind kind, String ref) =>
      _dao.add(kind.name, ref, at: _clock());

  @override
  Future<void> unpin(CountdownPinKind kind, String ref) =>
      _dao.remove(kind.name, ref);

  /// Drops pins whose event or person was deleted.
  Future<void> prune() => _dao.pruneMissing();
}
