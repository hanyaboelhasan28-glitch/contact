import 'package:cntact/core/home/widgets/empty_list_widget.dart';
import 'package:flutter/material.dart';

import '../theme/app_assets.dart';
import '../theme/app_colors.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = 'Home-screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.darkBlue,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image(image: AssetImage(AppAssets.routeTitle)),
            EmptyListWidget(),
          ],
        ),
      ),
    );
  }
}
