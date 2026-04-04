part of '../{{feature_name.snakeCase()}}_page.dart';

class _{{feature_name.pascalCase()}}FilterBottomSheet extends StatefulWidget {
  const _{{feature_name.pascalCase()}}FilterBottomSheet();

  static Future<void> show({required BuildContext context, required {{feature_name.pascalCase()}}Cubit {{feature_name.camelCase()}}Cubit}) async {
    await showAppModalBottomSheet<void>(
      context: context,
      hasTopInductor: false,
      child: BlocProvider.value(value: {{feature_name.camelCase()}}Cubit, child: const _{{feature_name.pascalCase()}}FilterBottomSheet()),
    );
  }

  @override
  State<_{{feature_name.pascalCase()}}FilterBottomSheet> createState() => _{{feature_name.pascalCase()}}FilterBottomSheetState();
}

class _{{feature_name.pascalCase()}}FilterBottomSheetState extends State<_{{feature_name.pascalCase()}}FilterBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return BlocSelector<{{feature_name.pascalCase()}}Cubit,{{feature_name.pascalCase()}}State , Get{{feature_name.pascalCase()}}Params>(
      selector: (state) {
        return state.params;
      },
      builder: (context, paramsState) {
        return Column(
          children: [
            SizedBox(height: 20),

            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: BlocListener<{{feature_name.pascalCase()}}Cubit, {{feature_name.pascalCase()}}State>(
                    listenWhen: (previous, current) => previous.get{{feature_name.pascalCase()}}State != current.get{{feature_name.pascalCase()}}State,
                    listener: (context, state) {
                      if (state.get{{feature_name.pascalCase()}}State.isFailure) {
                        AppToasts.error(context, message: state.get{{feature_name.pascalCase()}}State.failure?.message ?? appLocalizer.somethingWentWrong);
                      }
                    },
                    child: BlocBuilder<{{feature_name.pascalCase()}}Cubit, {{feature_name.pascalCase()}}State>(
                      builder: (context, state) {
                        return AppButton(
                          text: "appLocalizer.filtering",
                          buttonColor: AppColors.primary,
                          onPressed: () {
                            final cubit = context.read<{{feature_name.pascalCase()}}Cubit>();
                            cubit.updateParams(paramsState);
                            cubit.get{{feature_name.pascalCase()}}();
                            AppRouter.pop();
                          },
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppButton(
                    text: appLocalizer.cancel,
                    onPressed: () {
                      final cubit = context.read<{{feature_name.pascalCase()}}Cubit>();
                      cubit.resetParams();
                      cubit.get{{feature_name.pascalCase()}}();
                      AppRouter.pop();
                    },
                    buttonColor: AppColors.primary50,
                    textStyle: TextStyles.medium16.copyWith(color: AppColors.primary),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
