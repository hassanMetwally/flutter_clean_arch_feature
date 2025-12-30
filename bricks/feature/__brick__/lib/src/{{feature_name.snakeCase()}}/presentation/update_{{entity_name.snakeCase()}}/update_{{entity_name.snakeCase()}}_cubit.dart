import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';
import '../../domain/entities/{{entity_name.snakeCase()}}_entity.dart';
import '../../domain/usecases/add_{{entity_name.snakeCase()}}_usecase.dart';
import '../../domain/usecases/update_{{entity_name.snakeCase()}}_usecase.dart';

part 'update_{{entity_name.snakeCase()}}_state.dart';

@injectable
class Update{{entity_name.pascalCase()}}Cubit extends Cubit<Update{{entity_name.pascalCase()}}State> {
  final Update{{entity_name.pascalCase()}}Usecase _update{{entity_name.pascalCase()}}Usecase;

  Update{{entity_name.pascalCase()}}Cubit(this._update{{entity_name.pascalCase()}}Usecase) : super(Update{{entity_name.pascalCase()}}State.initial());

  void setInitialParams({{entity_name.pascalCase()}}Entity? {{entity_name.pascalCase()}}Entity) {
    if ({{entity_name.pascalCase()}}Entity == null) return;
    emit(state.copyWith(params: Upsert{{entity_name.pascalCase()}}Params.fromEntity({{entity_name.pascalCase()}}Entity)));
  }

  void update{{entity_name.pascalCase()}}() async {
    emit(state.copyWith(update{{entity_name.pascalCase()}}State: const Async.loading()));
    final result = await _update{{entity_name.pascalCase()}}Usecase(state.params);
    result.fold(
      (failure) => emit(state.copyWith(update{{entity_name.pascalCase()}}State: Async.failure(failure))),
      (data) => emit(state.copyWith(update{{entity_name.pascalCase()}}State: Async.success(data))),
    );
  }

  void updateParams(Upsert{{entity_name.pascalCase()}}Params params) {
    emit(state.copyWith(params: params));
  }

  @override
  void emit(Update{{entity_name.pascalCase()}}State state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
