/// How urgent a task is, from [low] to [urgent].
///
/// The names are the stored values.
enum Priority {
  /// Can wait.
  low,

  /// The default.
  medium,

  /// Should be done soon.
  high,

  /// Should be done now.
  urgent,
}
