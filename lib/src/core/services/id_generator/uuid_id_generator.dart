import 'package:momentum/src/core/services/id_generator/id_generator.dart';
import 'package:uuid/uuid.dart';

/// [IdGenerator] of random (version 4) UUIDs.
class UuidIdGenerator implements IdGenerator {
  /// A UUID generator.
  const new();

  @override
  String newId() => const Uuid().v4();
}
