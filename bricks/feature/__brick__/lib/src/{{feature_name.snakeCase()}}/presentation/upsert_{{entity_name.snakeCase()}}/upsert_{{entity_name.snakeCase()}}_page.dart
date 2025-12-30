import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/core.dart';
import '../../../../../../core/di/di.dart';
import '../../../../../../material/buttons/app_button.dart';
import '../../../../../../material/toast/app_toast.dart';
import '../../../../material/inputs/app_text_form_field.dart';
import '../../../../material/inputs/media_field.dart';
import '../../domain/entities/{{entity_name.snakeCase()}}_entity.dart';
import '../../domain/usecases/add_{{entity_name.snakeCase()}}_usecase.dart';
import '../{{feature_name.snakeCase()}}/utils/{{feature_name.snakeCase()}}_subscription.dart';
import '../show_{{entity_name.snakeCase()}}_details/utils/{{entity_name.snakeCase()}}_details_subscription.dart';
import 'upsert_{{entity_name.snakeCase()}}_cubit.dart';

class Upsert{{entity_name.pascalCase()}}Page extends StatelessWidget {
  final {{entity_name.pascalCase()}}Entity? {{entity_name.camelCase()}}Entity;
  const Upsert{{entity_name.pascalCase()}}Page({super.key, this.{{entity_name.camelCase()}}Entity});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => injector<Upsert{{entity_name.pascalCase()}}Cubit>()..setInitialParams({{entity_name.camelCase()}}Entity),
      child: _Upsert{{entity_name.pascalCase()}}Body({{entity_name.camelCase()}}Entity: {{entity_name.camelCase()}}Entity),
    );
  }
}

class _Upsert{{entity_name.pascalCase()}}Body extends StatefulWidget {
  final {{entity_name.pascalCase()}}Entity? {{entity_name.camelCase()}}Entity;
  const _Upsert{{entity_name.pascalCase()}}Body({this.{{entity_name.camelCase()}}Entity});

  @override
  State<_Upsert{{entity_name.pascalCase()}}Body> createState() => _Upsert{{entity_name.pascalCase()}}BodyState();
}

class _Upsert{{entity_name.pascalCase()}}BodyState extends State<_Upsert{{entity_name.pascalCase()}}Body> {
  late final Upsert{{entity_name.pascalCase()}}Cubit _{{entity_name.camelCase()}}Cubit;
  @override
  void initState() {
    super.initState();
    _{{entity_name.camelCase()}}Cubit = context.read<Upsert{{entity_name.pascalCase()}}Cubit>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.{{entity_name.camelCase()}}Entity == null ? "appLocalizer.add" : "appLocalizer.update"),
      ),
      body: BlocSelector<Upsert{{entity_name.pascalCase()}}Cubit, Upsert{{entity_name.pascalCase()}}State, Upsert{{entity_name.pascalCase()}}Params>(
        selector: (state) {
          return state.params;
        },
        builder: (context, paramsState) {
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Form(
                      key: paramsState.formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(appLocalizer.enterFollowingData, style: TextStyles.regular14),
                          const SizedBox(height: 16),
                          AppTextFormField(
                            controller: paramsState.name,
                            label: appLocalizer.name,
                            // hint: appLocalizer.enterName,
                          ),
                          const SizedBox(height: 30),
                          MediaFieldWidget(
                            controller: paramsState.imageController,
                            label: "appLocalizer.image",
                            hint: "appLocalizer.enterImage",
                            validationMessage: "appLocalizer.attachImage",
                            // hasRequiredSymbol: true,
                            // canPickPdf: true,
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                BlocConsumer<Upsert{{entity_name.pascalCase()}}Cubit, Upsert{{entity_name.pascalCase()}}State>(
                  listener: (context, state) {
                    if (state.upsert{{entity_name.pascalCase()}}State.isSuccess) {
                      {{feature_name.pascalCase()}}Subscription.pushUpdate(NoParams());
                      AppRouter.pop();
                      if (widget.{{entity_name.camelCase()}}Entity != null) {
                        {{entity_name.pascalCase()}}DetailSubscription.pushUpdate(NoParams());
                      }
                      AppToasts.success(
                        context,
                        message: widget.{{entity_name.camelCase()}}Entity == null ? "appLocalizer.AddedSuccessfully" : "appLocalizer.UpdatedSuccessfully",
                      );
                    } else if (state.upsert{{entity_name.pascalCase()}}State.isFailure) {
                      AppToasts.error(context, message: state.upsert{{entity_name.pascalCase()}}State.errorMessage ?? appLocalizer.somethingWentWrong);
                    }
                  },
                  builder: (context, state) {
                    return SafeArea(
                      top: false,
                      child: AppButton(
                        isLoading: state.upsert{{entity_name.pascalCase()}}State.isLoading,
                        text: widget.{{entity_name.camelCase()}}Entity == null ? "appLocalizer.add" : "appLocalizer.update",
                        onPressed: () {
                          paramsState.formKey.currentState?.save();
                          if (paramsState.formKey.currentState?.validate() ?? false) {
                            // final params = paramsState.copyWith(
                            // );
                            // _{{entity_name.camelCase()}}Cubit.updateParams(params);
                            if (widget.{{entity_name.camelCase()}}Entity == null) {
                              _{{entity_name.camelCase()}}Cubit.add{{entity_name.pascalCase()}}();
                            } else {
                              _{{entity_name.camelCase()}}Cubit.update{{entity_name.pascalCase()}}();
                            }
                          }
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
