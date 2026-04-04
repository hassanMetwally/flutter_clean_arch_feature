import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../../core/core.dart';
import '../../../../../../core/di/di.dart';
import '../../../../../../material/app_fail_widget.dart';
import '../../../../../../material/media/svg_icon.dart';
import '../../../../../../material/spin_kit_loading_widget.dart';
import '../../../../../../material/app_empty_widget.dart';
import '../../../../material/buttons/app_button.dart';
import '../../../../material/media/app_image.dart';
import '../../../../material/overlay/show_modal_bottom_sheet.dart';
import '../../../../material/toast/app_toast.dart';
import '../../domain/entities/{{entity_name.snakeCase()}}_entity.dart';
import '../../domain/usecases/get_{{feature_name.snakeCase()}}_usecase.dart';
import '{{feature_name.snakeCase()}}_cubit.dart';
import 'utils/{{feature_name.snakeCase()}}_subscription.dart';

part 'widgets/{{entity_name.snakeCase()}}_card.dart';
part 'widgets/{{feature_name.snakeCase()}}_filter_bottomsheet.dart';

class {{feature_name.pascalCase()}}Page extends StatelessWidget {
  const {{feature_name.pascalCase()}}Page({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context) => injector<{{feature_name.pascalCase()}}Cubit>()..get{{feature_name.pascalCase()}}(), child: const _{{feature_name.pascalCase()}}Body());
  }
}

class _{{feature_name.pascalCase()}}Body extends StatefulWidget {
  const _{{feature_name.pascalCase()}}Body();

  @override
  State<_{{feature_name.pascalCase()}}Body> createState() => _{{feature_name.pascalCase()}}BodyState();
}

class _{{feature_name.pascalCase()}}BodyState extends State<_{{feature_name.pascalCase()}}Body> {
  final _{{feature_name.camelCase()}}SubscriptionObj = CompositeSubscription();
  final ScrollController _scrollController = ScrollController();
  late final {{feature_name.pascalCase()}}Cubit _cubit;

  void _{{feature_name.camelCase()}}SubsriptionListener() {
    _{{feature_name.camelCase()}}SubscriptionObj.add(
      {{feature_name.pascalCase()}}Subscription.stream().listen((params) {
        _cubit.get{{feature_name.pascalCase()}}();
      }),
    );
  }

  @override
  void initState() {
    super.initState();
    _cubit = context.read<{{feature_name.pascalCase()}}Cubit>();
    _{{feature_name.camelCase()}}SubsriptionListener();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent) {
        if (mounted) {
          _cubit.getMore{{feature_name.pascalCase()}}();
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _{{feature_name.camelCase()}}SubscriptionObj.dispose();
    super.dispose();
  }

  Widget child = const SizedBox();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("appLocalizer._"),
        actions: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              // AppRouter.pushNamed('', arguments: const Upsert{{entity_name.pascalCase()}}Page());
            },
            child: Container(
              margin: const EdgeInsetsDirectional.only(end: 20),
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 7),
              decoration: BoxDecoration(
                color: AppColors.primary50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.primary),
              ),
              child: Row(
                children: [
                  const AppSvgIcon(path: 'AppIcons.addCircle'),
                  const SizedBox(width: 2),
                  Text("appLocalizer.add_", style: TextStyles.regular12.copyWith(color: AppColors.primary)),
                ],
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: AppColors.black50, // border color
            height: 1.0,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: BlocBuilder<{{feature_name.pascalCase()}}Cubit, {{feature_name.pascalCase()}}State>(
          builder: (context, state) {
            if (state.get{{feature_name.pascalCase()}}State.isLoading) {
              child = const SpinKitLoadingWidget();
            } else if (state.get{{feature_name.pascalCase()}}State.isFailure) {
              child = AppFailWidget(onRetry: () => context.read<{{feature_name.pascalCase()}}Cubit>().get{{feature_name.pascalCase()}}());
            } else if (state.get{{feature_name.pascalCase()}}State.isSuccess) {
              final List<{{entity_name.pascalCase()}}Entity> data = state.get{{feature_name.pascalCase()}}State.data!;
              child = LiquidPullToRefresh(
                color: AppColors.backgroundColor,
                backgroundColor: AppColors.primary,
                onRefresh: () {
                  return context.read<{{feature_name.pascalCase()}}Cubit>().get{{feature_name.pascalCase()}}();
                },
               child: data.isNotEmpty
                    ? Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Text("appLocalizer.", style: TextStyles.medium16)),
                              const SizedBox(width: 12),
                              GestureDetector(
                                onTap: () => _{{feature_name.pascalCase()}}FilterBottomSheet.show(
                                  context: context,
                                  {{feature_name.camelCase()}}Cubit: context.read<{{feature_name.pascalCase()}}Cubit>(),
                                ),
                                child: AppSvgIcon(path: "AppIcons.documentFilter"),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Expanded(
                            child:ListView.separated(
                              controller: _scrollController,
                              physics: const AlwaysScrollableScrollPhysics(),
                              itemBuilder: (context, index) => _{{entity_name.pascalCase()}}Card(entity: data[index]),
                              itemCount: data.length,
                              padding: EdgeInsets.zero,
                              separatorBuilder: (context, index) => const SizedBox(height: 8),
                            ),
                          ),
                        ]
                    )
                    : const AppEmptyWidget(),
              );
            }
            return Column(children: [Expanded(child: child)]);
          },
        ),
      ),
    );
  }
}
