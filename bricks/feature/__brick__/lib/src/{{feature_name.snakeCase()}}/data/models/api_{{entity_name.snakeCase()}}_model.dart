import '../../../../core/core.dart';
import '../../domain/entities/{{entity_name.snakeCase()}}_entity.dart';

class Api{{entity_name.pascalCase()}}Model {
  final int? id;
  final String? name;
  final AttachmentEntity? image;

  Api{{entity_name.pascalCase()}}Model({
    required this.id,
    required this.name,
    required this.image,
  });

  factory Api{{entity_name.pascalCase()}}Model.fromJson(Map<String, dynamic> json) => Api{{entity_name.pascalCase()}}Model(
        id: json["id"],
        name: json["name"],
        image: AttachmentEntity.fromNetwork(url: json["image"]),
      );
}

extension {{entity_name.pascalCase()}}ApiModelEXT on Api{{entity_name.pascalCase()}}Model {
  {{entity_name.pascalCase()}}Entity get map => {{entity_name.pascalCase()}}Entity(
        id: id ?? 0,
        name: name ?? '',
        image: image ?? const AttachmentEntity.empty(),
      );
}
