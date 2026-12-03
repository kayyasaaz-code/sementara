import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class PosterHeaderWidget extends StatelessWidget {
  const PosterHeaderWidget({super.key, required this.onShareTap});

  final VoidCallback onShareTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Poster Generator Otomatis',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Laporan kesehatan bulanan untuk wali',
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        // TODO [TEMAN]: Sambungkan aksi share/ekspor poster ke widget/gambar hasil render teman.
        Material(
          color: AppColors.surfaceNav,
          shape: const CircleBorder(),
          child: InkWell(
            onTap: onShareTap,
            customBorder: const CircleBorder(),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border),
              ),
              child: const Icon(
                Icons.share_outlined,
                color: AppColors.textPrimary,
                size: 19,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
