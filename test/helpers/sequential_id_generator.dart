import 'package:momentum/src/core/services/id_generator/id_generator.dart';

/// [IdGenerator] that counts: `id-1`, `id-2`, and so on.
class SequentialIdGenerator implements IdGenerator {
  var _last = 0;

  @override
  String newId() => 'id-${++_last}';
}
