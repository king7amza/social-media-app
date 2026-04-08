import 'package:flutter/material.dart';
import 'package:social_media_app/core/utils/themes/app_colors.dart';

class MainButtonWidget extends StatelessWidget {
  final VoidCallback? onPressed;
  final String title;
  const MainButtonWidget({super.key, this.onPressed, required this.title});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final size = MediaQuery.sizeOf(context);
    return Container(
      height: size.height * 0.073,
      width: size.width,
      decoration: BoxDecoration(
        color: colorScheme.primary,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
            color: AppColors.whiteColor,
            fontSize: size.height * 0.026,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
