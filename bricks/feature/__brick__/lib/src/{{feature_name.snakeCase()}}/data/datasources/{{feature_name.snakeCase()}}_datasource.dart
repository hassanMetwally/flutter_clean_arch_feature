import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';
import '../../domain/usecases/add_{{entity_name.snakeCase()}}_usecase.dart';
import '../../domain/usecases/get_{{feature_name.snakeCase()}}_usecase.dart';
import '../../domain/usecases/toggle_{{entity_name.snakeCase()}}_status_usecase.dart';
import '../models/api_{{entity_name.snakeCase()}}_details_model.dart';
import '../models/api_{{entity_name.snakeCase()}}_model.dart';

abstract class {{feature_name.pascalCase()}}Datasource {
  Future<Api{{entity_name.pascalCase()}}Model> add{{entity_name.pascalCase()}}(Upsert{{entity_name.pascalCase()}}Params params);
  Future<Api{{entity_name.pascalCase()}}Model> update{{entity_name.pascalCase()}}(Upsert{{entity_name.pascalCase()}}Params params);
  Future<{{entity_name.pascalCase()}}DetailsModel> show{{entity_name.pascalCase()}}Details(int id);
  Future<ApiPaginatedData<Api{{entity_name.pascalCase()}}Model>> get{{feature_name.pascalCase()}}(Get{{feature_name.pascalCase()}}Params params);
  Future<String> delete{{entity_name.pascalCase()}}(int id);
  Future<String> toggle{{entity_name.pascalCase()}}Status(Toggle{{entity_name.pascalCase()}}StatusParams params);
}

@Injectable(as: {{feature_name.pascalCase()}}Datasource)
class {{feature_name.pascalCase()}}DatasourceImpl extends {{feature_name.pascalCase()}}Datasource {
  final DioHelper _dioHelper;

  {{feature_name.pascalCase()}}DatasourceImpl(this._dioHelper);

  @override
  Future<Api{{entity_name.pascalCase()}}Model> add{{entity_name.pascalCase()}}(Upsert{{entity_name.pascalCase()}}Params params) async {
    try {
      final response = await _dioHelper.post(url: "ApiConstants.appRoleApi('/reps')", body: params.toMap);
      return Api{{entity_name.pascalCase()}}Model.fromJson(response['data']);
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<String> delete{{entity_name.pascalCase()}}(int id) async {
    try {
      final response = await _dioHelper.delete(url: "ApiConstants.appRoleApi('/reps/$id')");
      return response['message'];
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<{{entity_name.pascalCase()}}DetailsModel> show{{entity_name.pascalCase()}}Details(int id) async {
    try {
      final response = await _dioHelper.get(url: "ApiConstants.appRoleApi('/reps/$id')");
      return {{entity_name.pascalCase()}}DetailsModel.fromJson(response['data']);
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<ApiPaginatedData<Api{{entity_name.pascalCase()}}Model>> get{{feature_name.pascalCase()}}(Get{{feature_name.pascalCase()}}Params params) async {
    try {
      final response = await _dioHelper.get(url: "ApiConstants.appRoleApi('/reps')", queryParameters: params.toMap);
      final data = ApiPaginatedData<Api{{entity_name.pascalCase()}}Model>.fromJson(
        response['data'],
        getData: (dataList) => dataList.map((e) => Api{{entity_name.pascalCase()}}Model.fromJson(e)).toList(),
      );
      return data;
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<Api{{entity_name.pascalCase()}}Model> update{{entity_name.pascalCase()}}(Upsert{{entity_name.pascalCase()}}Params params) async {
    try {
      final response = await _dioHelper.post(url: "ApiConstants.appRoleApi('/reps/${params.id}')", body: params.toMap);
      return Api{{entity_name.pascalCase()}}Model.fromJson(response['data']);
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<String> toggle{{entity_name.pascalCase()}}Status(Toggle{{entity_name.pascalCase()}}StatusParams params) async {
    try {
      switch (params.toggleAction) {
        case {{entity_name.pascalCase()}}StatusToggleActionEnum.makeAsSold:
          final response = await _dioHelper.post(url: "ApiConstants.appRoleApi('/ads/mark-as-sold/${params.id}')");
          return response['message'];
        case {{entity_name.pascalCase()}}StatusToggleActionEnum.pay:
          final response = await _dioHelper.post(url: "ApiConstants.appRoleApi('/ads/pay/${params.id}', body: params.toMap)");
          return response['message'];
        case {{entity_name.pascalCase()}}StatusToggleActionEnum.cancel:
          final response = await _dioHelper.post(url: "ApiConstants.appRoleApi('/ads/expire/${params.id}')");
          return response['message'];
        case {{entity_name.pascalCase()}}StatusToggleActionEnum.favorite:
          final response = await _dioHelper.post(url: "ApiConstants.appRoleApi('/ads/${params.id}/favorite')");
          return response['message'];
      }
    } catch (_) {
      rethrow;
    }
  }
}
