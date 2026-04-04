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
import 'update_{{entity_name.snakeCase()}}_cubit.dart';

class Update{{entity_name.pascalCase()}}Page extends StatelessWidget {
  final {{entity_name.pascalCase()}}Entity? {{entity_name.camelCase()}}Entity;
  const Update{{entity_name.pascalCase()}}Page({super.key, this.{{entity_name.camelCase()}}Entity});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => injector<Update{{entity_name.pascalCase()}}Cubit>()..setInitialParams({{entity_name.camelCase()}}Entity),
      child: _Update{{entity_name.pascalCase()}}Body({{entity_name.camelCase()}}Entity: {{entity_name.camelCase()}}Entity),
    );
  }
}

class _Update{{entity_name.pascalCase()}}Body extends StatefulWidget {
  final {{entity_name.pascalCase()}}Entity? {{entity_name.camelCase()}}Entity;
  const _Update{{entity_name.pascalCase()}}Body({this.{{entity_name.camelCase()}}Entity});

  @override
  State<_Update{{entity_name.pascalCase()}}Body> createState() => _Update{{entity_name.pascalCase()}}BodyState();
}

class _Update{{entity_name.pascalCase()}}BodyState extends State<_Update{{entity_name.pascalCase()}}Body> {
  late final Update{{entity_name.pascalCase()}}Cubit _{{entity_name.camelCase()}}Cubit;
  @override
  void initState() {
    super.initState();
    _{{entity_name.camelCase()}}Cubit = context.read<Update{{entity_name.pascalCase()}}Cubit>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('appLocalizer.update'),
      ),
      body: BlocSelector<Update{{entity_name.pascalCase()}}Cubit, Update{{entity_name.pascalCase()}}State, Upsert{{entity_name.pascalCase()}}Params>(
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
                          Text("appLocalizer.enterFollowingData", style: TextStyles.regular14),
                          const SizedBox(height: 16),
                          AppTextFormField(
                            controller: paramsState.name,
                            label: "appLocalizer.name",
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
                BlocConsumer<Update{{entity_name.pascalCase()}}Cubit, Update{{entity_name.pascalCase()}}State>(
                  listener: (context, state) {
                    if (state.update{{entity_name.pascalCase()}}State.isSuccess) {
                      {{feature_name.pascalCase()}}Subscription.pushUpdate(NoParams());
                      AppRouter.pop();
                      {{entity_name.pascalCase()}}DetailSubscription.pushUpdate(NoParams());
                      AppToasts.success(
                        context,
                        message: "appLocalizer.UpdatedSuccessfully",
                      );
                    } else if (state.update{{entity_name.pascalCase()}}State.isFailure) {
                      AppToasts.error(context, message: state.update{{entity_name.pascalCase()}}State.errorMessage ?? '');
                    }
                  },
                  builder: (context, state) {
                    return SafeArea(
                      top: false,
                      child: AppButton(
                        isLoading: state.update{{entity_name.pascalCase()}}State.isLoading,
                        text: "appLocalizer.update",
                        onPressed: () {
                          paramsState.formKey.currentState?.save();
                          if (paramsState.formKey.currentState?.validate() ?? false) {
                            // final params = paramsState.copyWith(
                            // );
                            // _{{entity_name.camelCase()}}Cubit.updateParams(params);
                            _{{entity_name.camelCase()}}Cubit.update{{entity_name.pascalCase()}}();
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
