import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../models/poster_model.dart';

class PosterSheets {
  const PosterSheets._();

  static Future<PosterSiswiOption?> pickSiswi({
    required BuildContext context,
    required List<PosterSiswiOption> daftarSiswi,
    required PosterSiswiOption selectedSiswi,
  }) {
    return showModalBottomSheet<PosterSiswiOption>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pilih Siswi',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              for (final item in daftarSiswi)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: item.id == selectedSiswi.id
                            ? AppColors.primaryBlue
                            : AppColors.border,
                      ),
                    ),
                    tileColor: item.id == selectedSiswi.id
                        ? AppColors.primaryBlue.withAlpha(28)
                        : AppColors.surfaceInput,
                    title: Text(
                      item.displayLabel,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      item.kamar,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12.5,
                      ),
                    ),
                    trailing: item.id == selectedSiswi.id
                        ? const Icon(
                            Icons.check_circle_rounded,
                            color: AppColors.accentBlue,
                          )
                        : null,
                    onTap: () => Navigator.pop(sheetContext, item),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  static Future<PosterDownloadFormat?> pickFormat({
    required BuildContext context,
    required PosterSiswiOption siswi,
    required String bulan,
    required String tahun,
  }) {
    return showModalBottomSheet<PosterDownloadFormat>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 6, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pilih Format Unduhan',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(
                'Poster A4 ${siswi.nama} • $bulan $tahun',
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 14),
              _FormatOption(
                icon: Icons.image_outlined,
                title: 'Download via PNG',
                subtitle: 'Simpan poster sebagai gambar (.png)',
                onTap: () =>
                    Navigator.pop(sheetContext, PosterDownloadFormat.png),
              ),
              const SizedBox(height: 10),
              _FormatOption(
                icon: Icons.picture_as_pdf_outlined,
                title: 'Download via PDF',
                subtitle: 'Simpan poster sebagai dokumen A4 (.pdf)',
                onTap: () =>
                    Navigator.pop(sheetContext, PosterDownloadFormat.pdf),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FormatOption extends StatelessWidget {
  const _FormatOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      tileColor: AppColors.surfaceInput,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
      leading: Icon(icon, color: AppColors.accentBlue),
      title: Text(
        title,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w700,
          fontSize: 14,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
      ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: AppColors.textSecondary,
      ),
    );
  }
}
