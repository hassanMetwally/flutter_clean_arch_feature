import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';
import '../../domain/entities/{{entity_name.snakeCase()}}_details_entity.dart';
import '../../domain/entities/{{entity_name.snakeCase()}}_entity.dart';
import '../../domain/repositories/{{feature_name.snakeCase()}}_repository.dart';
import '../../domain/usecases/add_{{entity_name.snakeCase()}}_usecase.dart';
import '../../domain/usecases/get_{{feature_name.snakeCase()}}_usecase.dart';
import '../../domain/usecases/toggle_{{entity_name.snakeCase()}}_status_usecase.dart';
import '../datasources/{{feature_name.snakeCase()}}_datasource.dart';
import '../models/api_{{entity_name.snakeCase()}}_details_model.dart';
import '../models/api_{{entity_name.snakeCase()}}_model.dart';

@Injectable(as: {{feature_name.pascalCase()}}Repository)
class {{feature_name.pascalCase()}}RepositoryImpl extends {{feature_name.pascalCase()}}Repository {
  final {{feature_name.pascalCase()}}Datasource _dataSource;

  {{feature_name.pascalCase()}}RepositoryImpl(this._dataSource);

  @override
  DomainServiceType<{{entity_name.pascalCase()}}Entity> add{{entity_name.pascalCase()}}(Upsert{{entity_name.pascalCase()}}Params params) async {
    return await failureCollect(() async {
      final result = await _dataSource.add{{entity_name.pascalCase()}}(params);
      return Right(result.map);
    });
  }

  @override
  DomainServiceType<String> delete{{entity_name.pascalCase()}}(int id) async {
    return await failureCollect(() async {
      final result = await _dataSource.delete{{entity_name.pascalCase()}}(id);
      return Right(result);
    });
  }

  @override
  DomainServiceType<{{entity_name.pascalCase()}}DetailsEntity> show{{entity_name.pascalCase()}}Details(int id) async {
    return await failureCollect(() async {
      final result = await _dataSource.show{{entity_name.pascalCase()}}Details(id);
      return Right(result.map);
    });
  }

  @override
  DomainServiceType<PaginatedData<{{entity_name.pascalCase()}}Entity>> get{{feature_name.pascalCase()}}(Get{{feature_name.pascalCase()}}Params params) async {
    return await failureCollect(() async {
      final result = await _dataSource.get{{feature_name.pascalCase()}}(params);

      return Right(result.map((data) => data.map));
    });
  }

  @override
  DomainServiceType<{{entity_name.pascalCase()}}Entity> update{{entity_name.pascalCase()}}(Upsert{{entity_name.pascalCase()}}Params params) async {
    return await failureCollect(() async {
      final result = await _dataSource.update{{entity_name.pascalCase()}}(params);
      return Right(result.map);
    });
  }

  @override
  DomainServiceType<String> togggle{{entity_name.pascalCase()}}Status(Toggle{{entity_name.pascalCase()}}StatusParams params) async {
    return await failureCollect(() async {
      final result = await _dataSource.toggle{{entity_name.pascalCase()}}Status(params);
      return Right(result);
    });
  }
}
