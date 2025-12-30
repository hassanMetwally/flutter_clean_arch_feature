import '../../../../../../core/core.dart';
import '../entities/{{entity_name.snakeCase()}}_details_entity.dart';
import '../entities/{{entity_name.snakeCase()}}_entity.dart';
import '../usecases/add_{{entity_name.snakeCase()}}_usecase.dart';
import '../usecases/get_{{feature_name.snakeCase()}}_usecase.dart';
import '../usecases/toggle_{{entity_name.snakeCase()}}_status_usecase.dart';

abstract class {{feature_name.pascalCase()}}Repository {
  DomainServiceType<{{entity_name.pascalCase()}}Entity> add{{entity_name.pascalCase()}}(Upsert{{entity_name.pascalCase()}}Params params);
  DomainServiceType<{{entity_name.pascalCase()}}Entity> update{{entity_name.pascalCase()}}(Upsert{{entity_name.pascalCase()}}Params params);
  DomainServiceType<{{entity_name.pascalCase()}}DetailsEntity> show{{entity_name.pascalCase()}}Details(int id);
  DomainServiceType<PaginatedData<{{entity_name.pascalCase()}}Entity>> get{{feature_name.pascalCase()}}(Get{{feature_name.pascalCase()}}Params params);
  DomainServiceType<String> delete{{entity_name.pascalCase()}}(int id);
  DomainServiceType<String> togggle{{entity_name.pascalCase()}}Status(Toggle{{entity_name.pascalCase()}}StatusParams params);
}
