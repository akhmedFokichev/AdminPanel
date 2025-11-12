import 'package:dartz/dartz.dart';
import '../entities/example_entity.dart';
import '../../../../core/errors/failures.dart';

abstract class ExampleRepository {
  Future<Either<Failure, List<ExampleEntity>>> getExamples();
}

