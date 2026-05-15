import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/data/app_data.dart';
import '../../core/models/group.dart';
import '../../core/viewmodels/selection_viewmodel.dart';
import '../widgets/app_header.dart';

class GroupSelectionScreen extends StatelessWidget {
  const GroupSelectionScreen({super.key});

  void _onGroupTap(BuildContext context, Group group) {
    context.read<SelectionViewModel>().selectGroup(group);
    Navigator.pushNamed(context, AppRoutes.subjectSelection);
  }

  @override
  Widget build(BuildContext context) {
    const double cardRadius = 16;
    const double iconSize = 64.0;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // HEADER
          const AppHeader(),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // TITLE
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(cardRadius),
                    ),
                    child: Center(
                      child: Text('Select your Group', style: AppTextStyles.title36()),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // GROUP LIST
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(cardRadius),
                    ),
                    child: Column(
                      children: List.generate(AppData.groups.length, (i) {
                        final group = AppData.groups[i];
                        final isLast = i == AppData.groups.length - 1;
                        return Column(
                          children: [
                            // GROUP ITEM
                            InkWell(
                              onTap: () => _onGroupTap(context, group),
                              borderRadius: BorderRadius.circular(8),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 16,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: iconSize,
                                      height: iconSize,
                                      decoration: const BoxDecoration(
                                        color: AppColors.primaryGreen,
                                        shape: BoxShape.circle,
                                      ),
                                      clipBehavior: Clip.antiAlias,
                                      child: Image.asset(
                                        group.iconPath,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    const SizedBox(width: 24),
                                    Text(
                                      group.name,
                                      style: AppTextStyles.item40(),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            // DIVIDER
                            if (!isLast)
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: Divider(
                                  height: 1,
                                  thickness: 1,
                                  color: AppColors.divider,
                                ),
                              ),
                          ],
                        );
                      }),
                    ),
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
