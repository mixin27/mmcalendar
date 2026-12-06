import 'package:get_it/get_it.dart';

/// What a countdown pin points at.
enum CountdownPinKind {
  holiday,
  event,
  birthday;

  static CountdownPinKind? fromName(String name) {
    for (final k in values) {
      if (k.name == name) return k;
    }
    return null;
  }
}

/// Something the user counts down to on Home and in the Countdown widget.
class CountdownPin {
  const CountdownPin({
    required this.kind,
    required this.ref,
    required this.createdAt,
  });

  final CountdownPinKind kind;

  /// The holiday's catalog id, or the event's or person's id as text.
  final String ref;
  final DateTime createdAt;

  /// Stable across app runs: `holiday:thingyan`, `event:12`, `birthday:3`.
  String get id => '${kind.name}:$ref';

  @override
  bool operator ==(Object other) =>
      other is CountdownPin && other.kind == kind && other.ref == ref;

  @override
  int get hashCode => Object.hash(kind, ref);

  @override
  String toString() => 'CountdownPin($id)';
}

/// Countdown pins, for the holiday, event and person pages that add them
/// without depending on the feature that shows them.
abstract interface class CountdownPinsPort {
  /// Every pin, oldest first, as they change. Pins of deleted events and
  /// people are left out.
  Stream<List<CountdownPin>> watchPins();

  Future<void> pin(CountdownPinKind kind, String ref);

  Future<void> unpin(CountdownPinKind kind, String ref);
}

/// The app's [CountdownPinsPort], when registered.
CountdownPinsPort? get countdownPins =>
    GetIt.instance.isRegistered<CountdownPinsPort>()
    ? GetIt.instance<CountdownPinsPort>()
    : null;
