part of 'update_{{entity_name.snakeCase()}}_cubit.dart';

class Update{{entity_name.pascalCase()}}State extends Equatable {
  final Async<{{entity_name.pascalCase()}}Entity> update{{entity_name.pascalCase()}}State;
  final Upsert{{entity_name.pascalCase()}}Params params;

  const Update{{entity_name.pascalCase()}}State({required this.update{{entity_name.pascalCase()}}State, required this.params});

  factory Update{{entity_name.pascalCase()}}State.initial() {
    return Update{{entity_name.pascalCase()}}State(update{{entity_name.pascalCase()}}State: const Async.initial(), params: Upsert{{entity_name.pascalCase()}}Params.initial());
  }

  Update{{entity_name.pascalCase()}}State copyWith({Async<{{entity_name.pascalCase()}}Entity>? update{{entity_name.pascalCase()}}State, Upsert{{entity_name.pascalCase()}}Params? params}) {
    return Update{{entity_name.pascalCase()}}State(
      update{{entity_name.pascalCase()}}State: update{{entity_name.pascalCase()}}State ?? this.update{{entity_name.pascalCase()}}State,
      params: params ?? this.params,
    );
  }

  @override
  List<Object> get props => [update{{entity_name.pascalCase()}}State, params];
}
