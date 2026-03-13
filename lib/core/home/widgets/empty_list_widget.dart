import 'package:cntact/core/theme/app_colors.dart';
import 'package:cntact/core/theme/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../theme/app_assets.dart';

class EmptyListWidget extends StatelessWidget {
  const EmptyListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(AppAnimations.emptyListAnimation),
          const SizedBox(height: 16),
          const Text(
            AppStrings.noContacts,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.gold,
              fontSize: 20,
              fontWeight: FontWeight.bold, // طبقاً لـ Task Description: Title Large
            ),
          ),
        ],
      ),
    );
  }
}
