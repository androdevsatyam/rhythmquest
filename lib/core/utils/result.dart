import 'package:fpdart/fpdart.dart';
import 'package:rhythmquest/core/errors/failures.dart';

/// Type alias for Either-based results in the domain layer.
typedef Result<T> = Either<Failure, T>;
