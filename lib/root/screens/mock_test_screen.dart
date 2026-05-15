import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/viewmodels/mock_test_viewmodel.dart';
import '../widgets/app_header.dart';

class MockTestScreen extends StatelessWidget {
  const MockTestScreen({super.key});

  void _onSubmit(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.result);
  }

  @override
  Widget build(BuildContext context) {
    const double cardRadius = 16;

    final vm = context.watch<MockTestViewModel>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // HEADER
          const AppHeader(),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(cardRadius),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // MOCK TEST TITLE
                    Center(
                      child: Text('Mock Test', style: AppTextStyles.mockTitle()),
                    ),

                    const SizedBox(height: 20),

                    // QUESTIONS
                    ...vm.questions.map((question) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // QUESTION TEXT
                            Text(question.text, style: AppTextStyles.mockQuestion()),

                            const SizedBox(height: 8),

                            // OPTIONS
                            ...List.generate(question.options.length, (i) {
                              final isSelected = vm.isSelected(question.id, i);
                              return GestureDetector(
                                onTap: () => context
                                    .read<MockTestViewModel>()
                                    .selectAnswer(question.id, i),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                  child: Row(
                                    children: [
                                      AnimatedContainer(
                                        duration: const Duration(milliseconds: 150),
                                        width: 18,
                                        height: 18,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: isSelected
                                                ? AppColors.primaryGreen
                                                : Colors.black54,
                                            width: 1.5,
                                          ),
                                          color: isSelected
                                              ? AppColors.primaryGreen
                                              : Colors.transparent,
                                          borderRadius: BorderRadius.circular(3),
                                        ),
                                        child: isSelected
                                            ? const Icon(
                                                Icons.check,
                                                size: 12,
                                                color: Colors.white,
                                              )
                                            : null,
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          question.options[i],
                                          style: AppTextStyles.mockQuestion(),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                      );
                    }),

                    const SizedBox(height: 8),

                    // SUBMIT BUTTON
                    GestureDetector(
                      onTap: () => _onSubmit(context),
                      child: Container(
                        height: 52,
                        decoration: BoxDecoration(
                          color: AppColors.darkGreen,
                          borderRadius: BorderRadius.circular(cardRadius),
                        ),
                        child: Center(
                          child: Text('Submit', style: AppTextStyles.buttonLabel()),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
