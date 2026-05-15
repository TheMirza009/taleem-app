import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/viewmodels/assistant_viewmodel.dart';
import '../widgets/app_header.dart';

class AssistantScreen extends StatefulWidget {
  const AssistantScreen({super.key});

  @override
  State<AssistantScreen> createState() => _AssistantScreenState();
}

class _AssistantScreenState extends State<AssistantScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onSend() {
    final vm = context.read<AssistantViewModel>();
    if (!vm.hasInput) return;
    vm.sendMessage();
    _controller.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const double cardRadius = 16;
    const double inputRadius = 12;

    final vm = context.watch<AssistantViewModel>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // HEADER
          const AppHeader(),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // CHAT AREA
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(cardRadius),
                      ),
                      child: vm.messages.isEmpty
                          ? Center(
                              child: Text(
                                'Enter your Queries',
                                style: AppTextStyles.chatAreaHint(),
                              ),
                            )
                          : ListView.separated(
                              controller: _scrollController,
                              itemCount: vm.messages.length,
                              separatorBuilder: (_, _) => const SizedBox(height: 12),
                              itemBuilder: (_, i) {
                                final msg = vm.messages[i];
                                return Align(
                                  alignment: msg.isUser
                                      ? Alignment.centerRight
                                      : Alignment.centerLeft,
                                  child: Container(
                                    constraints: BoxConstraints(
                                      maxWidth:
                                          MediaQuery.of(context).size.width * 0.7,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: msg.isUser
                                          ? AppColors.primaryGreen
                                          : const Color(0xFFF0F0F0),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      msg.text,
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: msg.isUser
                                            ? Colors.white
                                            : Colors.black87,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // INPUT BOX
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(inputRadius),
                      border: Border.all(color: AppColors.chatInputBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // TEXT FIELD
                        TextField(
                          controller: _controller,
                          onChanged: context.read<AssistantViewModel>().updateInput,
                          style: const TextStyle(fontSize: 15),
                          decoration: InputDecoration(
                            hintText: 'What would you like to know?',
                            hintStyle: AppTextStyles.chatInputHint(),
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                          maxLines: null,
                          textInputAction: TextInputAction.newline,
                        ),

                        const SizedBox(height: 8),

                        // ACTION ROW
                        Row(
                          children: [
                            // ICON BUTTONS
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              child: const Row(
                                children: [
                                  _InputIconButton(icon: Icons.image_outlined),
                                  SizedBox(width: 4),
                                  _InputIconButton(icon: Icons.code),
                                  SizedBox(width: 4),
                                  _InputIconButton(icon: Icons.mic_none),
                                ],
                              ),
                            ),

                            const Spacer(),

                            // SEND BUTTON
                            GestureDetector(
                              onTap: _onSend,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 150),
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: vm.hasInput
                                      ? AppColors.primaryGreen
                                      : AppColors.sendButtonBg,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.arrow_upward,
                                  size: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InputIconButton extends StatelessWidget {
  final IconData icon;

  const _InputIconButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: const BoxDecoration(shape: BoxShape.circle),
      child: Icon(icon, size: 20, color: Colors.black54),
    );
  }
}
