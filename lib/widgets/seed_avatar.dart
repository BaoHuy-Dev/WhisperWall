import 'package:flutter/material.dart';

import '../theme.dart';

/// Avatar tròn hiển thị một chữ/số, màu nền sinh ra theo [seed]
/// để mỗi người dùng có một màu riêng.
class SeedAvatar extends StatelessWidget {
  final String label;
  final int seed;
  final double size;

  const SeedAvatar({
    super.key,
    required this.label,
    required this.seed,
    this.size = 44,
  });

  @override
  Widget build(BuildContext context) {
    final color = AppColors.avatarColor(seed);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.35),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: size * 0.38,
        ),
      ),
    );
  }
}
