import 'package:core/errors/app_failure.dart';
import 'package:fpdart/fpdart.dart';

typedef AppResult<T> = Either<AppFailure, T>;
