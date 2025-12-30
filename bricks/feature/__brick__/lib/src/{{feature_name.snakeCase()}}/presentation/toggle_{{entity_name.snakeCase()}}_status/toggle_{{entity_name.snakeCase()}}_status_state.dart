part of 'toggle_{{entity_name.snakeCase()}}_status_cubit.dart';

class Toggle{{entity_name.pascalCase()}}StatusState extends Equatable {
  final Async<String> toggle{{entity_name.pascalCase()}}StatusState;

  const Toggle{{entity_name.pascalCase()}}StatusState({required this.toggle{{entity_name.pascalCase()}}StatusState});

  const Toggle{{entity_name.pascalCase()}}StatusState.initial() : toggle{{entity_name.pascalCase()}}StatusState = const Async.initial();

  Toggle{{entity_name.pascalCase()}}StatusState copyWith({
    Async<String>? toggle{{entity_name.pascalCase()}}StatusState,
  }) {
    return Toggle{{entity_name.pascalCase()}}StatusState(
      toggle{{entity_name.pascalCase()}}StatusState: toggle{{entity_name.pascalCase()}}StatusState ?? this.toggle{{entity_name.pascalCase()}}StatusState,
    );
  }

  @override
  List<Object> get props => [toggle{{entity_name.pascalCase()}}StatusState];
}
