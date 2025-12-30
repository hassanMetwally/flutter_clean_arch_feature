import '../../../../core/core.dart';
import '../../domain/entities/{{entity_name.snakeCase()}}_details_entity.dart';
import 'api_{{entity_name.snakeCase()}}_model.dart';

class {{entity_name.pascalCase()}}DetailsModel extends Api{{entity_name.pascalCase()}}Model {
  final String? description;

  {{entity_name.pascalCase()}}DetailsModel({
    required super.id,
    required super.name,
    required super.image,
    required this.description,
  });

  factory {{entity_name.pascalCase()}}DetailsModel.fromJson(Map<String, dynamic> json) => {{entity_name.pascalCase()}}DetailsModel(
        id: json["id"],
        name: json["name"],
        image: AttachmentEntity.fromNetwork(url: json["image"]),
        description: json["description"],
      );
}

extension {{entity_name.pascalCase()}}DetailsModelEXT on {{entity_name.pascalCase()}}DetailsModel {
  {{entity_name.pascalCase()}}DetailsEntity get map => {{entity_name.pascalCase()}}DetailsEntity(
        id: id ?? 0,
        name: name ?? '',
        image: image ?? const AttachmentEntity.empty(),
        description: description ?? '',
      );
}
