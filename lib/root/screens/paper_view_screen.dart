import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/viewmodels/selection_viewmodel.dart';
import '../widgets/app_header.dart';

class PaperViewScreen extends StatelessWidget {
  const PaperViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const double cardRadius = 16;

    final vm = context.watch<SelectionViewModel>();
    final title = vm.currentPaperTitle;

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
                  // PAPER TITLE
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(cardRadius),
                    ),
                    child: Text(title, style: AppTextStyles.paperTitle()),
                  ),

                  const SizedBox(height: 12),

                  // PAPER CONTENT PLACEHOLDER
                  Container(
                    height: 500,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(cardRadius),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.description_outlined,
                          size: 64,
                          color: AppColors.primaryGreen,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '$title\nPast Paper',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.paperTitle().copyWith(fontSize: 24),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Paper content loads here',
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // PRACTICE BUTTON
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, AppRoutes.actionSelection),
                    child: Container(
                      height: 60,
                      decoration: BoxDecoration(
                        color: AppColors.primaryGreen,
                        borderRadius: BorderRadius.circular(cardRadius),
                      ),
                      child: Center(
                        child: Text('Practice', style: AppTextStyles.pastPapersButton()),
                      ),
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
