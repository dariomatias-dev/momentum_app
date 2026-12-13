import 'package:freezed_annotation/freezed_annotation.dart';

part 'subtask.freezed.dart';

/// A checklist item inside a task.
@freezed
abstract class Subtask with _$Subtask {
  /// A checklist item.
  const factory({
    required String id,
    required String title,
    @Default(false) bool done,
  }) = _Subtask;

  const new _();

  /// Reads the stored form.
  // A block body keeps freezed from generating its own serialization.
  factory fromJson(Map<String, Object?> json) {
    return Subtask(
      id: json['id']! as String,
      title: json['title']! as String,
      done: json['done'] as bool? ?? false,
    );
  }

  /// The stored form.
  Map<String, Object?> toJson() => {'id': id, 'title': title, 'done': done};
}
