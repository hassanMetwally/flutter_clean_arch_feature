import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';
import '../repositories/{{feature_name.snakeCase()}}_repository.dart';

@injectable
class Toggle{{entity_name.pascalCase()}}StatusUseCase extends IUseCase<String, Toggle{{entity_name.pascalCase()}}StatusParams> {
  final {{feature_name.pascalCase()}}Repository _repository;

  Toggle{{entity_name.pascalCase()}}StatusUseCase(this._repository);
  @override
  Future<Either<Failure, String>> call(Toggle{{entity_name.pascalCase()}}StatusParams params) {
    return _repository.togggle{{entity_name.pascalCase()}}Status(params);
  }
}

class Toggle{{entity_name.pascalCase()}}StatusParams {
  final int id;
  final {{entity_name.pascalCase()}}StatusToggleActionEnum toggleAction;

  Toggle{{entity_name.pascalCase()}}StatusParams({
    required this.id,
    required this.toggleAction,
  });
}

enum {{entity_name.pascalCase()}}StatusToggleActionEnum { pay, cancel, makeAsSold, favorite }
