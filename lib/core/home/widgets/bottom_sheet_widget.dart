import 'package:cntact/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

import 'input_card_widget.dart';

class BottomSheetWidget extends StatelessWidget {
  const BottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.darkBlue,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            InputCardWidget(),

          ],
        ),
      ),
    );
  }
}
