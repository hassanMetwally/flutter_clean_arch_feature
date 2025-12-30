import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';
import '../../domain/entities/{{entity_name.snakeCase()}}_entity.dart';
import '../../domain/usecases/add_{{entity_name.snakeCase()}}_usecase.dart';

part 'add_{{entity_name.snakeCase()}}_state.dart';

@injectable
class Add{{entity_name.pascalCase()}}Cubit extends Cubit<Add{{entity_name.pascalCase()}}State> {
  final Add{{entity_name.pascalCase()}}Usecase _add{{entity_name.pascalCase()}}Usecase;

  Add{{entity_name.pascalCase()}}Cubit(this._add{{entity_name.pascalCase()}}Usecase) : super(Add{{entity_name.pascalCase()}}State.initial());

  void add{{entity_name.pascalCase()}}() async {
    emit(state.copyWith(add{{entity_name.pascalCase()}}State: const Async.loading()));
    final result = await _add{{entity_name.pascalCase()}}Usecase(state.params);
    result.fold(
      (failure) => emit(state.copyWith(add{{entity_name.pascalCase()}}State: Async.failure(failure))),
      (data) => emit(state.copyWith(add{{entity_name.pascalCase()}}State: Async.success(data))),
    );
  }

  void updateParams(Upsert{{entity_name.pascalCase()}}Params params) {
    emit(state.copyWith(params: params));
  }

  @override
  void emit(Add{{entity_name.pascalCase()}}State state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
