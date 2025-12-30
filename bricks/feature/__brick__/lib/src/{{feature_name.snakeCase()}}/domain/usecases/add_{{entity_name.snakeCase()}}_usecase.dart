import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';
import '../../../../material/inputs/validator_field/validator_field.dart';
import '../entities/{{entity_name.snakeCase()}}_entity.dart';
import '../repositories/{{feature_name.snakeCase()}}_repository.dart';

@injectable
class Add{{entity_name.pascalCase()}}Usecase extends IUseCase<{{entity_name.pascalCase()}}Entity, Upsert{{entity_name.pascalCase()}}Params> {
  final {{feature_name.pascalCase()}}Repository _repository;

  Add{{entity_name.pascalCase()}}Usecase(this._repository);

  @override
  Future<Either<Failure, {{entity_name.pascalCase()}}Entity>> call(Upsert{{entity_name.pascalCase()}}Params params) {
    return _repository.add{{entity_name.pascalCase()}}(params);
  }
}

class Upsert{{entity_name.pascalCase()}}Params extends Equatable {
  final int? id;
  final GlobalKey<FormState> formKey;
  final TextEditingController name;
  final ValidatorFieldController<AttachmentEntity?> imageController;

  const Upsert{{entity_name.pascalCase()}}Params({
    this.id,
    required this.formKey,
    required this.name,
    required this.imageController,
  });

  Upsert{{entity_name.pascalCase()}}Params.initial()
      : this(
            id: null,
            formKey: GlobalKey<FormState>(),
            name: TextEditingController(),
            imageController: ValidatorFieldController<AttachmentEntity?>());

  Upsert{{entity_name.pascalCase()}}Params copyWith({
    int? id,
    TextEditingController? name,
    TextEditingController? mobile,
    ValidatorFieldController<AttachmentEntity?>? imageController,
  }) {
    return Upsert{{entity_name.pascalCase()}}Params(
      id: id ?? this.id,
      formKey: formKey,
      name: name ?? this.name,
      imageController: imageController ?? this.imageController,
    );
  }

  factory Upsert{{entity_name.pascalCase()}}Params.fromEntity({{entity_name.pascalCase()}}Entity entity) {
    return Upsert{{entity_name.pascalCase()}}Params(
      id: entity.id,
      formKey: GlobalKey<FormState>(),
      name: TextEditingController(text: entity.name),
      imageController: ValidatorFieldController<AttachmentEntity?>(initialValue: entity.image),
    );
  }

  Map<String, dynamic> get toMap => {
        'name': name.text,
        if (imageController.value != null) 'avatar': imageController.value!.path.toMultipartFile,
        if (id != null) '_method': 'PUT',
      };

  @override
  List<Object?> get props => [id, formKey, name, imageController];
}
