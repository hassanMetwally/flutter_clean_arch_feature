import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/core.dart';
import '../../domain/usecases/toggle_{{entity_name.snakeCase()}}_status_usecase.dart';

part 'toggle_{{entity_name.snakeCase()}}_status_state.dart';

@injectable
class Toggle{{entity_name.pascalCase()}}StatusCubit extends Cubit<Toggle{{entity_name.pascalCase()}}StatusState> {
  final Toggle{{entity_name.pascalCase()}}StatusUseCase _toggle{{entity_name.pascalCase()}}StatusUseCase;
  Toggle{{entity_name.pascalCase()}}StatusCubit(this._toggle{{entity_name.pascalCase()}}StatusUseCase) : super(const Toggle{{entity_name.pascalCase()}}StatusState.initial());

  Future<void> toggle{{entity_name.pascalCase()}}Status(Toggle{{entity_name.pascalCase()}}StatusParams params) async {
    emit(state.copyWith(toggle{{entity_name.pascalCase()}}StatusState: const Async.loading()));
    final result = await _toggle{{entity_name.pascalCase()}}StatusUseCase(params);
    result.fold(
      (failure) => emit(state.copyWith(toggle{{entity_name.pascalCase()}}StatusState: Async.failure(failure))),
      (data) => emit(state.copyWith(toggle{{entity_name.pascalCase()}}StatusState: Async.success(data))),
    );
  }

  @override
  void emit(Toggle{{entity_name.pascalCase()}}StatusState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
