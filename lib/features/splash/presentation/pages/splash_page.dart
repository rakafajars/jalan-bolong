import 'package:flutter/material.dart';
import 'package:jalan_bolong_apps/core/constants/app_colors.dart';
import 'package:jalan_bolong_apps/core/theme/text_styles.dart';
import 'package:jalan_bolong_apps/gen/assets.gen.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            Assets.images.backgroundMap.path,
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),
          Align(
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: .center,
              children: [
                Container(
                  height: 96,
                  width: 96,
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.azure50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Image.asset(
                    Assets.images.iconLapor.path,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  'Jalan Bolong',
                  style: TextStyles.textTheme.headlineLarge?.copyWith(
                    color: AppColors.azure8,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Laporkan Jalan Rusak, Perbaiki Bersama.',
                  style: TextStyles.textTheme.titleSmall?.copyWith(
                    color: AppColors.azure35,
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
