import 'package:{{project_name}}/core/errors/app_failure.dart';
import 'package:fpdart/fpdart.dart' show Either;

typedef AppResult<T> = Either<AppFailure, T>;
