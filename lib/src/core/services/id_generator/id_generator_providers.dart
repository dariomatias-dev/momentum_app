import 'package:momentum/src/core/services/id_generator/id_generator.dart';
import 'package:momentum/src/core/services/id_generator/uuid_id_generator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'id_generator_providers.g.dart';

/// The generator of identifiers for new data.
@Riverpod(keepAlive: true)
IdGenerator idGenerator(Ref ref) => const UuidIdGenerator();
