import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';
import '../../domain/entities/{{entity_name.snakeCase()}}_entity.dart';
import '../../domain/usecases/add_{{entity_name.snakeCase()}}_usecase.dart';
import '../../domain/usecases/update_{{entity_name.snakeCase()}}_usecase.dart';

part 'upsert_{{entity_name.snakeCase()}}_state.dart';

@Injectable()
class Upsert{{entity_name.pascalCase()}}Cubit extends Cubit<Upsert{{entity_name.pascalCase()}}State> {
  final Add{{entity_name.pascalCase()}}Usecase _add{{entity_name.pascalCase()}}Usecase;
  final Update{{entity_name.pascalCase()}}Usecase _update{{entity_name.pascalCase()}}Usecase;

  Upsert{{entity_name.pascalCase()}}Cubit(this._add{{entity_name.pascalCase()}}Usecase, this._update{{entity_name.pascalCase()}}Usecase) : super(Upsert{{entity_name.pascalCase()}}State.initial());

  void setInitialParams({{entity_name.pascalCase()}}Entity? {{entity_name.camelCase()}}Entity) {
    if ({{entity_name.camelCase()}}Entity == null) return;
    emit(state.copyWith(params: Upsert{{entity_name.pascalCase()}}Params.fromEntity({{entity_name.camelCase()}}Entity)));
  }

  void add{{entity_name.pascalCase()}}() async {
    emit(state.copyWith(upsert{{entity_name.pascalCase()}}State: const Async.loading()));
    final result = await _add{{entity_name.pascalCase()}}Usecase(state.params);
    result.fold(
      (failure) => emit(state.copyWith(upsert{{entity_name.pascalCase()}}State: Async.failure(failure))),
      (data) => emit(state.copyWith(upsert{{entity_name.pascalCase()}}State: Async.success(data))),
    );
  }

  void update{{entity_name.pascalCase()}}() async {
    emit(state.copyWith(upsert{{entity_name.pascalCase()}}State: const Async.loading()));
    final result = await _update{{entity_name.pascalCase()}}Usecase(state.params);
    result.fold(
      (failure) => emit(state.copyWith(upsert{{entity_name.pascalCase()}}State: Async.failure(failure))),
      (data) => emit(state.copyWith(upsert{{entity_name.pascalCase()}}State: Async.success(data))),
    );
  }

  void updateParams(Upsert{{entity_name.pascalCase()}}Params params) {
    emit(state.copyWith(params: params));
  }

  @override
  void emit(Upsert{{entity_name.pascalCase()}}State state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
