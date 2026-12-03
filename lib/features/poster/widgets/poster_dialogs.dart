import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../models/poster_model.dart';

class PosterDialogs {
  const PosterDialogs._();

  static void showMissingData({
    required BuildContext context,
    required PosterSiswiOption siswi,
    required String bulan,
    required String tahun,
  }) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Row(
          children: [
            Icon(
              Icons.warning_amber_rounded,
              color: AppColors.statusWatch,
              size: 22,
            ),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Data Belum Tersedia',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        content: Text(
          'Belum ada data pemeriksaan untuk ${siswi.nama} pada $bulan $tahun.',
          style: const TextStyle(color: AppColors.textSecondary, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Mengerti'),
          ),
        ],
      ),
    );
  }

  static void showDownloadSuccess({
    required BuildContext context,
    required String formatLabel,
    required String fileName,
    required String filePath,
  }) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(content: Text('Poster $formatLabel ($fileName) tersimpan.')),
      );

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Row(
          children: [
            const Icon(
              Icons.check_circle_rounded,
              color: AppColors.statusIdeal,
              size: 22,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Download $formatLabel Selesai',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          'File tersimpan di storage:\n$filePath',
          style: const TextStyle(color: AppColors.textSecondary, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Selesai'),
          ),
        ],
      ),
    );
  }
}
