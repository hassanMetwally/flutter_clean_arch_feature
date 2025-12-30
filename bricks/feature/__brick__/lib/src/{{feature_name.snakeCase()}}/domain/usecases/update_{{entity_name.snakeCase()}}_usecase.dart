import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';
import '../entities/{{entity_name.snakeCase()}}_entity.dart';
import '../repositories/{{feature_name.snakeCase()}}_repository.dart';
import 'add_{{entity_name.snakeCase()}}_usecase.dart';

@injectable
class Update{{entity_name.pascalCase()}}Usecase extends IUseCase<{{entity_name.pascalCase()}}Entity, Upsert{{entity_name.pascalCase()}}Params> {
  final {{feature_name.pascalCase()}}Repository _repository;

  Update{{entity_name.pascalCase()}}Usecase(this._repository);

  @override
  Future<Either<Failure, {{entity_name.pascalCase()}}Entity>> call(Upsert{{entity_name.pascalCase()}}Params params) {
    return _repository.update{{entity_name.pascalCase()}}(params);
  }
}
