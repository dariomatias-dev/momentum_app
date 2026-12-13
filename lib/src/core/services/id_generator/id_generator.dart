/// Creates identifiers for new data.
abstract interface class IdGenerator {
  /// An identifier not used before.
  String newId();
}
