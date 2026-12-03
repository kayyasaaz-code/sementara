import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class PosterMissingBanner extends StatelessWidget {
  const PosterMissingBanner({
    super.key,
    required this.namaSiswi,
    required this.bulan,
    required this.tahun,
  });

  final String namaSiswi;
  final String bulan;
  final String tahun;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.statusWatch.withAlpha(24),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.statusWatch.withAlpha(110)),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.info_outline_rounded,
            color: AppColors.statusWatch,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Belum ada pemeriksaan untuk $namaSiswi di $bulan $tahun.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
