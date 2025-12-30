import 'package:equatable/equatable.dart';

import '../../../../core/core.dart';

class {{entity_name.pascalCase()}}Entity extends Equatable {
  final int id;
  final String name;
  final AttachmentEntity image;

  const {{entity_name.pascalCase()}}Entity({
    required this.id,
    required this.name,
    required this.image,
  });

  const {{entity_name.pascalCase()}}Entity.initial()
      : id = 0,
        name = '',
        image = const AttachmentEntity.empty();

  @override
  List<Object?> get props => [id, name, image];
}
