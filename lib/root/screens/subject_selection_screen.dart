import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/data/app_data.dart';
import '../../core/models/subject.dart';
import '../../core/viewmodels/selection_viewmodel.dart';
import '../widgets/app_header.dart';

class SubjectSelectionScreen extends StatelessWidget {
  const SubjectSelectionScreen({super.key});

  void _onSubjectTap(BuildContext context, Subject subject) {
    context.read<SelectionViewModel>().selectSubject(subject);
    Navigator.pushNamed(context, AppRoutes.paperView);
  }

  @override
  Widget build(BuildContext context) {
    const double cardRadius = 16;
    const double circleSize = 64.0;

    final vm = context.watch<SelectionViewModel>();
    final groupType = vm.selectedGroup?.type;
    final subjects = groupType != null
        ? AppData.subjectsForGroup(groupType)
        : <Subject>[];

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
                      child: Text('Select your Subject', style: AppTextStyles.title36()),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // SUBJECT LIST
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(cardRadius),
                    ),
                    child: Column(
                      children: List.generate(subjects.length, (i) {
                        final subject = subjects[i];
                        final isLast = i == subjects.length - 1;
                        return Column(
                          children: [
                            // SUBJECT ITEM
                            InkWell(
                              onTap: () => _onSubjectTap(context, subject),
                              borderRadius: BorderRadius.circular(8),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 16,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: circleSize,
                                      height: circleSize,
                                      decoration: const BoxDecoration(
                                        color: AppColors.primaryGreen,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 24),
                                    Text(
                                      subject.name,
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
