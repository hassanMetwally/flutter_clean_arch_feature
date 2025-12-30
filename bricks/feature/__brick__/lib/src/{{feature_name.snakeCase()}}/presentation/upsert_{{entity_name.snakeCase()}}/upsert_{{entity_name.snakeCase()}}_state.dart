part of 'upsert_{{entity_name.snakeCase()}}_cubit.dart';

class Upsert{{entity_name.pascalCase()}}State extends Equatable {
  final Async<{{entity_name.pascalCase()}}Entity> upsert{{entity_name.pascalCase()}}State;
  final Upsert{{entity_name.pascalCase()}}Params params;

  const Upsert{{entity_name.pascalCase()}}State({required this.upsert{{entity_name.pascalCase()}}State, required this.params});

  factory Upsert{{entity_name.pascalCase()}}State.initial() {
    return Upsert{{entity_name.pascalCase()}}State(upsert{{entity_name.pascalCase()}}State: const Async.initial(), params: Upsert{{entity_name.pascalCase()}}Params.initial());
  }

  Upsert{{entity_name.pascalCase()}}State copyWith({Async<{{entity_name.pascalCase()}}Entity>? upsert{{entity_name.pascalCase()}}State, Upsert{{entity_name.pascalCase()}}Params? params}) {
    return Upsert{{entity_name.pascalCase()}}State(
      upsert{{entity_name.pascalCase()}}State: upsert{{entity_name.pascalCase()}}State ?? this.upsert{{entity_name.pascalCase()}}State,
      params: params ?? this.params,
    );
  }

  @override
  List<Object> get props => [upsert{{entity_name.pascalCase()}}State, params];
}
