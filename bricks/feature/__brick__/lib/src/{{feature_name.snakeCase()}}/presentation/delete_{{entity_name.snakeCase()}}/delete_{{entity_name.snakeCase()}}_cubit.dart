import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';
import '../../domain/usecases/delete_{{entity_name.snakeCase()}}_usecase.dart';

part 'delete_{{entity_name.snakeCase()}}_state.dart';

@injectable
class Delete{{entity_name.pascalCase()}}Cubit extends Cubit<Delete{{entity_name.pascalCase()}}State> {
  final Delete{{entity_name.pascalCase()}}Usecase _delete{{entity_name.pascalCase()}}usecase;

  Delete{{entity_name.pascalCase()}}Cubit(this._delete{{entity_name.pascalCase()}}usecase) : super(Delete{{entity_name.pascalCase()}}State.initial());

  void delete(int id) async {
    emit(state.copyWith(delete{{entity_name.pascalCase()}}State: const Async.loading()));
    final result = await _delete{{entity_name.pascalCase()}}usecase(id);
    result.fold(
      (failure) => emit(state.copyWith(delete{{entity_name.pascalCase()}}State: Async.failure(failure))),
      (data) => emit(state.copyWith(delete{{entity_name.pascalCase()}}State: Async.success(data))),
    );
  }

  @override
  void emit(Delete{{entity_name.pascalCase()}}State state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
