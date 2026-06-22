import 'package:flutter/material.dart';

import '../models/whisper.dart';
import '../theme.dart';
import '../utils.dart';
import 'seed_avatar.dart';

/// Thẻ hiển thị một lời thì thầm trong danh sách.
class WhisperCard extends StatelessWidget {
  final Whisper whisper;
  final VoidCallback onTap;

  const WhisperCard({super.key, required this.whisper, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SeedAvatar(
                    label: '${whisper.userId}',
                    seed: whisper.userId,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Người lạ #${whisper.userId}',
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          capitalize(whisper.title),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              color: AppColors.accent, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                whisper.body,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: const [
                  Icon(Icons.forum_rounded, size: 18, color: AppColors.accent),
                  SizedBox(width: 6),
                  Text(
                    'Xem tiếng vọng',
                    style: TextStyle(
                      color: AppColors.accent,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
