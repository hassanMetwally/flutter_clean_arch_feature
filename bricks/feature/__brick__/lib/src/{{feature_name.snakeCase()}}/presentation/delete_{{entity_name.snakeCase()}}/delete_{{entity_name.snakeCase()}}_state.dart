part of 'delete_{{entity_name.snakeCase()}}_cubit.dart';

class Delete{{entity_name.pascalCase()}}State extends Equatable {
  final Async<String> delete{{entity_name.pascalCase()}}State;
  const Delete{{entity_name.pascalCase()}}State({required this.delete{{entity_name.pascalCase()}}State});

  factory Delete{{entity_name.pascalCase()}}State.initial() {
    return const Delete{{entity_name.pascalCase()}}State(delete{{entity_name.pascalCase()}}State: Async.initial());
  }
  Delete{{entity_name.pascalCase()}}State copyWith({Async<String>? delete{{entity_name.pascalCase()}}State}) {
    return Delete{{entity_name.pascalCase()}}State(delete{{entity_name.pascalCase()}}State: delete{{entity_name.pascalCase()}}State ?? this.delete{{entity_name.pascalCase()}}State);
  }

  @override
  List<Object> get props => [delete{{entity_name.pascalCase()}}State];
}
