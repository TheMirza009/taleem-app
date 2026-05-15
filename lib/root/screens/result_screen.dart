import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/viewmodels/mock_test_viewmodel.dart';
import '../widgets/app_header.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  void _onSaveScore(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Score saved!')),
    );
  }

  void _onRetake(BuildContext context) {
    context.read<MockTestViewModel>().reset();
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.mockTest,
      (route) => route.settings.name == AppRoutes.actionSelection,
    );
  }

  @override
  Widget build(BuildContext context) {
    const double cardRadius = 20;
    const double buttonRadius = 28;

    final vm = context.watch<MockTestViewModel>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // HEADER
          const AppHeader(),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(cardRadius),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // CONGRATULATIONS
                    Text(
                      'Congratulations !',
                      style: AppTextStyles.congratsHeading(),
                    ),

                    const SizedBox(height: 24),

                    // YOU HAVE SCORED
                    Text(
                      'You have Scored',
                      style: AppTextStyles.congratsHeading(),
                    ),

                    const SizedBox(height: 12),

                    // SCORE VALUE
                    Text(
                      vm.scoreDisplay,
                      style: AppTextStyles.score(),
                    ),

                    const SizedBox(height: 40),

                    // SAVE SCORE BUTTON
                    SizedBox(
                      width: 226,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () => _onSaveScore(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.darkGreen,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(buttonRadius),
                          ),
                          elevation: 0,
                        ),
                        child: Text('Save Score', style: AppTextStyles.buttonLabel()),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // RETAKE BUTTON
                    SizedBox(
                      width: 226,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () => _onRetake(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.darkGreen,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(buttonRadius),
                          ),
                          elevation: 0,
                        ),
                        child: Text('Retake', style: AppTextStyles.buttonLabel()),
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
