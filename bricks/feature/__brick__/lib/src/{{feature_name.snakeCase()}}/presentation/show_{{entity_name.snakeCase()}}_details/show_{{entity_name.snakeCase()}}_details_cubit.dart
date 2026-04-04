import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';
import '../../domain/entities/{{entity_name.snakeCase()}}_details_entity.dart';
import '../../domain/usecases/show_{{entity_name.snakeCase()}}_details_usecase.dart';

part 'show_{{entity_name.snakeCase()}}_details_state.dart';

@injectable
class Show{{entity_name.pascalCase()}}DetailsCubit extends Cubit<Show{{entity_name.pascalCase()}}DetailsState> {
  final Show{{entity_name.pascalCase()}}DetailsUsecase _show{{entity_name.pascalCase()}}DetailsUsecase;
  Show{{entity_name.pascalCase()}}DetailsCubit(this._show{{entity_name.pascalCase()}}DetailsUsecase) : super(Show{{entity_name.pascalCase()}}DetailsState.initial());

  Future<void> get{{entity_name.pascalCase()}}Details(int id) async {
    emit(state.copyWith(get{{entity_name.pascalCase()}}State: const Async.loading()));
    final result = await _show{{entity_name.pascalCase()}}DetailsUsecase(id);
    result.fold(
      (failure) => emit(state.copyWith(get{{entity_name.pascalCase()}}State: Async.failure(failure))),
      (data) => emit(state.copyWith(get{{entity_name.pascalCase()}}State: Async.success(data))),
    );
  }

  void change{{entity_name.pascalCase()}}Locally() {
      final {{entity_name.camelCase()}} = state.get{{entity_name.pascalCase()}}State.data;
      if ({{entity_name.camelCase()}} != null) {
        emit(state.copyWith(get{{entity_name.pascalCase()}}State: Async.success({{entity_name.camelCase()}}.copyWith())));
      }
  }

  @override
  void emit(Show{{entity_name.pascalCase()}}DetailsState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
