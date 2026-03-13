import 'package:cntact/core/theme/app_assets.dart';
import 'package:cntact/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class InputCardWidget extends StatelessWidget {
  const InputCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.3,
          child: AspectRatio(
            aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: AppColors.gold),
              ),
              child: Lottie.asset(AppAnimations.imagePickerAnimation),
            ),
          ),
        ),
        SizedBox(width: 8),
        Expanded(
            child:
            Column(children: [
              Container(color: AppColors.red,)
            ])),
      ],
    );
  }
}
