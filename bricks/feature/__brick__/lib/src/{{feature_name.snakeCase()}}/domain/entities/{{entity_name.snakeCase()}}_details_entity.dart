import '{{entity_name.snakeCase()}}_entity.dart';

class {{entity_name.pascalCase()}}DetailsEntity extends {{entity_name.pascalCase()}}Entity {
  final String description;

  const {{entity_name.pascalCase()}}DetailsEntity({
    required super.id,
    required super.name,
    required super.image,
    required this.description,
  });

  const {{entity_name.pascalCase()}}DetailsEntity.initial()
      : description = '',
        super.initial();

  @override
  List<Object?> get props => super.props..addAll([description]);
}
