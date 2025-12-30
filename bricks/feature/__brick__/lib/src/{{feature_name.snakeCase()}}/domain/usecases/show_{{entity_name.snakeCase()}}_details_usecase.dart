import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';
import '../entities/{{entity_name.snakeCase()}}_details_entity.dart';
import '../repositories/{{feature_name.snakeCase()}}_repository.dart';

@injectable
class Show{{entity_name.pascalCase()}}DetailsUsecase extends IUseCase<{{entity_name.pascalCase()}}DetailsEntity, int> {
  final {{feature_name.pascalCase()}}Repository _repository;

  Show{{entity_name.pascalCase()}}DetailsUsecase(this._repository);

  @override
  Future<Either<Failure, {{entity_name.pascalCase()}}DetailsEntity>> call(int id) {
    return _repository.show{{entity_name.pascalCase()}}Details(id);
  }
}
