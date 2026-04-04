import '{{entity_name.snakeCase()}}_entity.dart';
import '../../../../core/core.dart';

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

  {{entity_name.pascalCase()}}DetailsEntity copyWith({String? description, AttachmentEntity? image, String? name, int? id}) {
    return {{entity_name.pascalCase()}}DetailsEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      description: description ?? this.description,
    );
  }

  @override
  List<Object?> get props => super.props..addAll([description]);
}
