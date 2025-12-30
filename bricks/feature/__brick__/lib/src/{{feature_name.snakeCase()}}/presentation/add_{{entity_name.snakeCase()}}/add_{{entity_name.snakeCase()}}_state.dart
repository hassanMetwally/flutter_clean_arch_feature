part of 'add_{{entity_name.snakeCase()}}_cubit.dart';

class Add{{entity_name.pascalCase()}}State extends Equatable {
  final Async<{{entity_name.pascalCase()}}Entity> add{{entity_name.pascalCase()}}State;
  final Upsert{{entity_name.pascalCase()}}Params params;

  const Add{{entity_name.pascalCase()}}State({required this.add{{entity_name.pascalCase()}}State, required this.params});

  factory Add{{entity_name.pascalCase()}}State.initial() {
    return Add{{entity_name.pascalCase()}}State(add{{entity_name.pascalCase()}}State: const Async.initial(), params: Upsert{{entity_name.pascalCase()}}Params.initial());
  }

  Add{{entity_name.pascalCase()}}State copyWith({Async<{{entity_name.pascalCase()}}Entity>? add{{entity_name.pascalCase()}}State, Upsert{{entity_name.pascalCase()}}Params? params}) {
    return Add{{entity_name.pascalCase()}}State(
      add{{entity_name.pascalCase()}}State: add{{entity_name.pascalCase()}}State ?? this.add{{entity_name.pascalCase()}}State,
      params: params ?? this.params,
    );
  }

  @override
  List<Object> get props => [add{{entity_name.pascalCase()}}State, params];
}
