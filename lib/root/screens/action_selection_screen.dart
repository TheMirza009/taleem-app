import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_text_styles.dart';
import '../widgets/app_header.dart';

class ActionSelectionScreen extends StatelessWidget {
  const ActionSelectionScreen({super.key});

  void _onMockTest(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.mockTest);
  }

  void _onAssistant(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.assistant);
  }

  @override
  Widget build(BuildContext context) {
    const double cardRadius = 16;
    const double circleSize = 64.0;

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
                      child: Text('Do you want ?', style: AppTextStyles.title36()),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ACTION LIST
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(cardRadius),
                    ),
                    child: Column(
                      children: [
                        // MOCK TEST ITEM
                        InkWell(
                          onTap: () => _onMockTest(context),
                          borderRadius: BorderRadius.circular(8),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 20,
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
                                  'Mock Test',
                                  style: AppTextStyles.item40().copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // DIVIDER
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: Divider(
                            height: 1,
                            thickness: 1,
                            color: AppColors.divider,
                          ),
                        ),

                        // ASSISTANT ITEM
                        InkWell(
                          onTap: () => _onAssistant(context),
                          borderRadius: BorderRadius.circular(8),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 20,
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
                                  'Assistant',
                                  style: AppTextStyles.item40().copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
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
