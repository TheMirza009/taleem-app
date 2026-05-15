import 'package:flutter/material.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 90,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF52C93C), AppColors.headerGreen],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Image.asset(
                AppAssets.headerLogo,
                height: 52,
                fit: BoxFit.contain,
              ),
              const Spacer(),
              Icon(
                Icons.format_list_bulleted,
                color: Colors.black87,
                size: 28,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
