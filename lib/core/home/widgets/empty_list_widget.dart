import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../theme/app_assets.dart';

class EmptyListWidget extends StatelessWidget {
  const EmptyListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Lottie.asset(AppAnimations.emptyListAnimation),

      ],
    );
  }
}
