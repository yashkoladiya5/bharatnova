import 'package:flutter/material.dart';
import '../../../core/constants/constants.dart';

class UserAvatar extends StatelessWidget {
  final String imageUrl;
  final double radius;
  final String name;

  const UserAvatar({
    super.key,
    required this.imageUrl,
    this.radius = AppSizes.avatarRadius,
    required this.name,
  });

  @override
  Widget build(context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.primary.withValues(alpha: 0.1),
      child: ClipOval(
        child: Image.network(
          imageUrl,
          width: radius * 2,
          height: radius * 2,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            final initial = name.isNotEmpty ? name[0].toUpperCase() : 'U';
            return Container(
              color: AppColors.primary,
              alignment: Alignment.center,
              child: Text(
                initial,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: radius * 0.8,
                ),
              ),
            );
          },
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(
              color: AppColors.border,
              width: radius * 2,
              height: radius * 2,
            );
          },
        ),
      ),
    );
  }
}
