import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_payload.freezed.dart';

/// What a notification is about, carried with it to open the right screen.
@freezed
sealed class NotificationPayload with _$NotificationPayload {
  const new _();

  /// The habit with [id].
  const factory habit(String id) = HabitPayload;

  /// The task with [id].
  const factory task(String id) = TaskPayload;

  /// The summary of the week.
  const factory summary() = SummaryPayload;

  /// Reads the text carried; null for one not known.
  static NotificationPayload? parse(String? text) => switch (text?.split(':')) {
    ['summary'] => const NotificationPayload.summary(),
    ['habit', final id] when id.isNotEmpty => NotificationPayload.habit(id),
    ['task', final id] when id.isNotEmpty => NotificationPayload.task(id),
    _ => null,
  };

  /// The text to carry.
  String encode() => switch (this) {
    HabitPayload(:final id) => 'habit:$id',
    TaskPayload(:final id) => 'task:$id',
    SummaryPayload() => 'summary',
  };
}
