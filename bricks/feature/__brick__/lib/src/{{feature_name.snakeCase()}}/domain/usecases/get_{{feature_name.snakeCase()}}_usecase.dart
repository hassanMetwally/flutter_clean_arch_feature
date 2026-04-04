import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:equatable/equatable.dart';

import '../../../../../../core/core.dart';
import '../entities/{{entity_name.snakeCase()}}_entity.dart';
import '../repositories/{{feature_name.snakeCase()}}_repository.dart';

@injectable
class Get{{feature_name.pascalCase()}}Usecase extends IUseCase<PaginatedData<{{entity_name.pascalCase()}}Entity>, Get{{feature_name.pascalCase()}}Params> {
  final {{feature_name.pascalCase()}}Repository _repository;

  Get{{feature_name.pascalCase()}}Usecase(this._repository);

  @override
  Future<Either<Failure, PaginatedData<{{entity_name.pascalCase()}}Entity>>> call(Get{{feature_name.pascalCase()}}Params params) {
    return _repository.get{{feature_name.pascalCase()}}(params);
  }
}

class Get{{feature_name.pascalCase()}}Params extends Equatable{
  final int page;

  const Get{{feature_name.pascalCase()}}Params({required this.page});

  const Get{{feature_name.pascalCase()}}Params.initial() : this(page: 1);

  Get{{feature_name.pascalCase()}}Params copyWith({int? page}) {
    return Get{{feature_name.pascalCase()}}Params(page: page ?? this.page);
  }

  Map<String, dynamic> get toMap => {'page': page};
  @override
  List<Object?> get props => [page];    
}
