import 'package:fpdart/fpdart.dart';
import 'package:{{project_name}}/core/errors/app_failure.dart';

typedef AppResult<T> = Either<AppFailure, T>;
