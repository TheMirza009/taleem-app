import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/data/app_data.dart';
import '../../core/models/board.dart';
import '../../core/viewmodels/selection_viewmodel.dart';
import '../widgets/app_header.dart';

class BoardSelectionScreen extends StatefulWidget {
  const BoardSelectionScreen({super.key});

  @override
  State<BoardSelectionScreen> createState() => _BoardSelectionScreenState();
}

class _BoardSelectionScreenState extends State<BoardSelectionScreen> {
  Board? _selected;

  void _onBoardTap(Board board) {
    setState(() => _selected = board);
  }

  void _onPapersTap() {
    if (_selected == null) return;
    context.read<SelectionViewModel>().selectBoard(_selected!);
    Navigator.pushNamed(context, AppRoutes.groupSelection);
  }

  @override
  Widget build(BuildContext context) {
    const double cardRadius = 16;
    const double boardIconRadius = 12;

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
                      child: Text('Select your Board', style: AppTextStyles.title36()),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // BOARD GRID
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(cardRadius),
                    ),
                    child: GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.85,
                      children: AppData.boards.map((board) {
                        final isSelected = _selected?.id == board.id;
                        return GestureDetector(
                          onTap: () => _onBoardTap(board),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(boardIconRadius),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primaryGreen
                                    : Colors.transparent,
                                width: 2.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.08),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(boardIconRadius),
                              child: Image.asset(
                                board.imagePath,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // PAST PAPERS BUTTON
                  GestureDetector(
                    onTap: _onPapersTap,
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: _selected != null ? 1.0 : 0.5,
                      child: Container(
                        height: 72,
                        decoration: BoxDecoration(
                          color: AppColors.primaryGreen,
                          borderRadius: BorderRadius.circular(cardRadius),
                        ),
                        child: Center(
                          child: Text('Past Papers', style: AppTextStyles.pastPapersButton()),
                        ),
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
