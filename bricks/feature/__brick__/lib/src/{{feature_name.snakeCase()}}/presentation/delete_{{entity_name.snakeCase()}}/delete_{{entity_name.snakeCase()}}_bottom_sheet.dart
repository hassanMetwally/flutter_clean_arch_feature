import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/core.dart';
import '../../../../../../core/di/di.dart';
import '../../../../../../material/buttons/app_button.dart';
import '../../../../../../material/media/svg_icon.dart';
import '../../../../../../material/overlay/show_modal_bottom_sheet.dart';
import '../../../../../../material/toast/app_toast.dart';
import '../{{feature_name.snakeCase()}}/utils/{{feature_name.snakeCase()}}_subscription.dart';
import 'delete_{{entity_name.snakeCase()}}_cubit.dart';

class Delete{{entity_name.pascalCase()}}BottomSheet extends StatelessWidget {
  final int id;
  final bool popToIndexPage;
  const Delete{{entity_name.pascalCase()}}BottomSheet({super.key, required this.id, this.popToIndexPage = false});

  static Future<void> show(BuildContext context, {required int id, bool popToIndexPage = false}) async {
    await showAppModalBottomSheet(
      child: BlocProvider(
        create: (context) => injector<Delete{{entity_name.pascalCase()}}Cubit>(),
        child: Delete{{entity_name.pascalCase()}}BottomSheet(id: id, popToIndexPage: popToIndexPage),
      ),
      context: context,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<Delete{{entity_name.pascalCase()}}Cubit, Delete{{entity_name.pascalCase()}}State>(
      listener: (context, state) {
        if (state.delete{{entity_name.pascalCase()}}State.isSuccess) {
          AppToasts.success(context, message: state.delete{{entity_name.pascalCase()}}State.data!);
          {{feature_name.pascalCase()}}Subscription.pushUpdate(NoParams());
          AppRouter.pop();
          if (popToIndexPage) {
            AppRouter.pop();
          }
        } else if (state.delete{{entity_name.pascalCase()}}State.isFailure) {
          AppToasts.error(context, message: state.delete{{entity_name.pascalCase()}}State.errorMessage ?? appLocalizer.somethingWentWrong);
          AppRouter.pop();
        }
      },
      builder: (context, state) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const AppSvgIcon(path: "AppIllustrations.profileDeleteIllustration"),
            const SizedBox(height: 16),
            Text("appLocalizer.confirmDelete{{entity_name.pascalCase()}}", style: TextStyles.bold18.copyWith(color: AppColors.black)),
            const SizedBox(height: 8),
            Text("appLocalizer.areYouSureYouWantToDelete{{entity_name.pascalCase()}}", style: TextStyles.regular14.copyWith(color: AppColors.primary)),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    isLoading: state.delete{{entity_name.pascalCase()}}State.isLoading,
                    text: "appLocalizer.delete{{entity_name.pascalCase()}}",
                    buttonColor: AppColors.primary,
                    onPressed: () => context.read<Delete{{entity_name.pascalCase()}}Cubit>().delete(id),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppButton(
                    text: appLocalizer.cancel,
                    buttonColor: AppColors.white,
                    textColor: AppColors.black800,
                    isEnabled: state.delete{{entity_name.pascalCase()}}State.isLoading == false,
                    onPressed: () => AppRouter.pop(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }
}
