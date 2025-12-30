import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';
import '../repositories/{{feature_name.snakeCase()}}_repository.dart';

@injectable
class Delete{{entity_name.pascalCase()}}Usecase extends IUseCase<String, int> {
  final {{feature_name.pascalCase()}}Repository _repository;

  Delete{{entity_name.pascalCase()}}Usecase(this._repository);

  @override
  Future<Either<Failure, String>> call(int id) {
    return _repository.delete{{entity_name.pascalCase()}}(id);
  }
}
