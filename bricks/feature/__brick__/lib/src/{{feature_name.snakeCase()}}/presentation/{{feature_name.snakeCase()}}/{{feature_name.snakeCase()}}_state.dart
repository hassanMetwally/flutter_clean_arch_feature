part of '{{feature_name.snakeCase()}}_cubit.dart';

class {{feature_name.pascalCase()}}State extends Equatable {
  final Async<List<{{entity_name.pascalCase()}}Entity>> get{{feature_name.pascalCase()}}State;
  final Get{{feature_name.pascalCase()}}Params params;
  final int currentPage;
  final int lastPage;
  const {{feature_name.pascalCase()}}State({
    required this.get{{feature_name.pascalCase()}}State,
    required this.params,
    this.currentPage = 1,
    this.lastPage = 1,
  });

  factory {{feature_name.pascalCase()}}State.initial() {
    return const {{feature_name.pascalCase()}}State(
      get{{feature_name.pascalCase()}}State: Async.initial(),
      params: Get{{feature_name.pascalCase()}}Params.initial(),
    );
  }

  {{feature_name.pascalCase()}}State copyWith({
    Async<List<{{entity_name.pascalCase()}}Entity>>? get{{feature_name.pascalCase()}}State,
    Get{{feature_name.pascalCase()}}Params? params,
    int? currentPage,
    int? lastPage,
  }) {
    return {{feature_name.pascalCase()}}State(
      get{{feature_name.pascalCase()}}State: get{{feature_name.pascalCase()}}State ?? this.get{{feature_name.pascalCase()}}State,
      params: params ?? this.params,
      currentPage: currentPage ?? this.currentPage,
      lastPage: lastPage ?? this.lastPage,
    );
  }

  @override
  List<Object> get props => [get{{feature_name.pascalCase()}}State, params, currentPage, lastPage];
}
