import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';
import '../../domain/entities/{{entity_name.snakeCase()}}_entity.dart';
import '../../domain/usecases/get_{{feature_name.snakeCase()}}_usecase.dart';

part '{{feature_name.snakeCase()}}_state.dart';

@injectable
class {{feature_name.pascalCase()}}Cubit extends Cubit<{{feature_name.pascalCase()}}State> {
  final Get{{feature_name.pascalCase()}}Usecase _get{{feature_name.pascalCase()}}Usecase;
  {{feature_name.pascalCase()}}Cubit(this._get{{feature_name.pascalCase()}}Usecase) : super({{feature_name.pascalCase()}}State.initial());

  Future<void> get{{feature_name.pascalCase()}}() async {
    emit(state.copyWith(get{{feature_name.pascalCase()}}State: const Async.loading(), currentPage: 1));
    final result = await _get{{feature_name.pascalCase()}}Usecase(state.params);
    result.fold(
      (failure) => emit(state.copyWith(get{{feature_name.pascalCase()}}State: Async.failure(failure))),
      (data) => emit(state.copyWith(get{{feature_name.pascalCase()}}State: Async.success(data.items), lastPage: data.pageInfo.lastPage)),
    );
  }

  Future<void> getMore{{feature_name.pascalCase()}}() async {
    if (state.currentPage == state.lastPage) return;
    emit(state.copyWith(currentPage: state.currentPage + 1));
    final result = await _get{{feature_name.pascalCase()}}Usecase(state.params.copyWith(page: state.currentPage));
    result.fold(
      (failure) => emit(state.copyWith(get{{feature_name.pascalCase()}}State: Async.failure(failure), currentPage: state.currentPage - 1)),
      (data) => emit(state.copyWith(get{{feature_name.pascalCase()}}State: Async.success([...state.get{{feature_name.pascalCase()}}State.data ?? [], ...data.items]))),
    );
  }
  void updateParams(Get{{feature_name.pascalCase()}}Params params) {
    emit(state.copyWith(params: params));
  }

  void resetParams() => emit(state.copyWith(params: Get{{feature_name.pascalCase()}}Params.initial()));

  void search() {
    emit(state.copyWith(params: state.params));
    get{{feature_name.pascalCase()}}();
  }


  @override
  void emit({{feature_name.pascalCase()}}State state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
