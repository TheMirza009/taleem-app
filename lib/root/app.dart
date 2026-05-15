import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_routes.dart';
import '../core/viewmodels/assistant_viewmodel.dart';
import '../core/viewmodels/mock_test_viewmodel.dart';
import '../core/viewmodels/selection_viewmodel.dart';
import 'screens/action_selection_screen.dart';
import 'screens/assistant_screen.dart';
import 'screens/board_selection_screen.dart';
import 'screens/group_selection_screen.dart';
import 'screens/mock_test_screen.dart';
import 'screens/paper_view_screen.dart';
import 'screens/result_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/subject_selection_screen.dart';

class TaleemApp extends StatelessWidget {
  const TaleemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SelectionViewModel()),
        ChangeNotifierProvider(create: (_) => MockTestViewModel()),
        ChangeNotifierProvider(create: (_) => AssistantViewModel()),
      ],
      child: MaterialApp(
        title: 'Taleem',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: AppColors.background,
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryGreen),
        ),
        initialRoute: AppRoutes.splash,
        routes: {
          AppRoutes.splash: (_) => const SplashScreen(),
          AppRoutes.boardSelection: (_) => const BoardSelectionScreen(),
          AppRoutes.groupSelection: (_) => const GroupSelectionScreen(),
          AppRoutes.subjectSelection: (_) => const SubjectSelectionScreen(),
          AppRoutes.paperView: (_) => const PaperViewScreen(),
          AppRoutes.actionSelection: (_) => const ActionSelectionScreen(),
          AppRoutes.mockTest: (_) => const MockTestScreen(),
          AppRoutes.result: (_) => const ResultScreen(),
          AppRoutes.assistant: (_) => const AssistantScreen(),
        },
      ),
    );
  }
}
