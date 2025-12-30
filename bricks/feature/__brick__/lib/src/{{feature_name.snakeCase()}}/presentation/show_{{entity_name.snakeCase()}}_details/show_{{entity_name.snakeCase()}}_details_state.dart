part of 'show_{{entity_name.snakeCase()}}_details_cubit.dart';

class Show{{entity_name.pascalCase()}}DetailsState extends Equatable {
  final Async<{{entity_name.pascalCase()}}DetailsEntity> get{{entity_name.pascalCase()}}State;
  const Show{{entity_name.pascalCase()}}DetailsState({required this.get{{entity_name.pascalCase()}}State});

  factory Show{{entity_name.pascalCase()}}DetailsState.initial() {
    return const Show{{entity_name.pascalCase()}}DetailsState(get{{entity_name.pascalCase()}}State: Async.initial());
  }

  Show{{entity_name.pascalCase()}}DetailsState copyWith({Async<{{entity_name.pascalCase()}}DetailsEntity>? get{{entity_name.pascalCase()}}State}) {
    return Show{{entity_name.pascalCase()}}DetailsState(get{{entity_name.pascalCase()}}State: get{{entity_name.pascalCase()}}State ?? this.get{{entity_name.pascalCase()}}State);
  }

  @override
  List<Object> get props => [get{{entity_name.pascalCase()}}State];
}
