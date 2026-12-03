import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../models/poster_model.dart';

class PosterPreviewGlassBox extends StatelessWidget {
  const PosterPreviewGlassBox({
    super.key,
    required this.siswi,
    required this.bulan,
    required this.tahun,
    required this.checkup,
    required this.catatanUstadzah,
    this.posterBoundaryKey,
  });

  final PosterSiswiOption siswi;
  final String bulan;
  final String tahun;
  final PosterCheckupRecord? checkup;
  final String catatanUstadzah;
  final GlobalKey? posterBoundaryKey;

  Color _statusColor(String kondisi) => switch (kondisi.toLowerCase()) {
    'sehat' || 'ideal' => AppColors.statusIdeal,
    'pantau' => AppColors.statusWatch,
    _ => AppColors.statusUnchecked,
  };

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1 / 1.414,
      child: RepaintBoundary(
        key: posterBoundaryKey,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.border, width: 1.2),
            boxShadow: const [
              BoxShadow(
                color: Color(0x66000000),
                blurRadius: 24,
                offset: Offset(0, 12),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              Positioned(
                top: -50,
                left: -24,
                right: -24,
                height: 220,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const Alignment(0, -0.3),
                      radius: 1.0,
                      colors: [
                        AppColors.primaryBlue.withAlpha(90),
                        AppColors.primaryBlue.withAlpha(20),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              if (checkup == null)
                _EmptyState(siswi: siswi, bulan: bulan, tahun: tahun)
              else
                _PosterContent(
                  siswi: siswi,
                  bulan: bulan,
                  tahun: tahun,
                  checkup: checkup!,
                  catatanUstadzah: catatanUstadzah,
                  statusColor: _statusColor(checkup!.kondisiUmum),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PosterContent extends StatelessWidget {
  const _PosterContent({
    required this.siswi,
    required this.bulan,
    required this.tahun,
    required this.checkup,
    required this.catatanUstadzah,
    required this.statusColor,
  });

  final PosterSiswiOption siswi;
  final String bulan;
  final String tahun;
  final PosterCheckupRecord checkup;
  final String catatanUstadzah;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final catatan = catatanUstadzah.trim().isEmpty
        ? 'Tidak ada catatan tambahan dari ustadzah.'
        : catatanUstadzah.trim();

    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: AppColors.primaryBlue.withAlpha(45),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.accentBlue.withAlpha(120),
                      ),
                    ),
                    child: const Icon(
                      Icons.shield_outlined,
                      size: 12,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'GARDA',
                    style: textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.0,
                      fontSize: 11.5,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 3.5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surfaceNav.withAlpha(220),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(
                  '$bulan $tahun',
                  style: textTheme.labelSmall?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Laporan Kesehatan Siswi',
            textAlign: TextAlign.center,
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              fontSize: 18,
              letterSpacing: -0.3,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            flex: 5,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 11,
                  child: _ProfileHeroCard(
                    siswi: siswi,
                    checkup: checkup,
                    statusColor: statusColor,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  flex: 10,
                  child: Column(
                    children: [
                      Expanded(
                        child: _MetricCard(
                          label: 'Berat Badan',
                          value: checkup.beratFormatted,
                          trailingTag: checkup.selisihBeratFormatted,
                          footerLeft: 'Tinggi ${checkup.tinggiCm} cm',
                          footerRight: checkup.kondisiUmum,
                          statusColor: statusColor,
                        ),
                      ),
                      const SizedBox(height: 9),
                      Expanded(
                        child: _MetricCard(
                          label: 'Tekanan Darah',
                          value: checkup.tekananDarah,
                          unit: 'mmHg',
                          progressValue: 0.62,
                          statusColor: statusColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          Expanded(
            flex: 3,
            child: Row(
              children: [
                Expanded(
                  child: _VitalCard(
                    icon: Icons.air_rounded,
                    label: 'SpO2',
                    value: '${checkup.spo2}%',
                    statusColor: statusColor,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _VitalCard(
                    icon: Icons.thermostat_rounded,
                    label: 'Suhu Tubuh',
                    value: checkup.suhuFormatted,
                    statusColor: statusColor,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _VitalCard(
                    icon: Icons.favorite_border_rounded,
                    label: 'Denyut Nadi',
                    value: '${checkup.nadiBpm} bpm',
                    statusColor: statusColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              gradient: AppColors.matteCardGradient,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.notes_rounded,
                      size: 14,
                      color: AppColors.accentBlue,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Catatan Ustadzah',
                      style: textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  catatan,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textPrimary,
                    fontSize: 11.5,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 7),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Diperiksa: ${checkup.tanggalCek}',
                style: textTheme.labelSmall?.copyWith(
                  color: AppColors.textMuted,
                  fontSize: 9,
                ),
              ),
              Text(
                'Unit Kesehatan Asrama • Garda App',
                style: textTheme.labelSmall?.copyWith(
                  color: AppColors.textMuted,
                  fontSize: 9,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfileHeroCard extends StatelessWidget {
  const _ProfileHeroCard({
    required this.siswi,
    required this.checkup,
    required this.statusColor,
  });

  final PosterSiswiOption siswi;
  final PosterCheckupRecord checkup;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        gradient: AppColors.primaryBlueGradient,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x441759E6),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.background.withAlpha(110),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  'AKTIF',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 8.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: AppColors.background.withAlpha(110),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.north_east_rounded,
                  size: 12,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.background.withAlpha(70),
                  border: Border.all(
                    color: Colors.white.withAlpha(190),
                    width: 2,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                // TODO [BACKEND]: Gunakan photoUrl dari Firestore (Image.network + errorBuilder) jika tidak kosong.
                child: siswi.photoAsset != null
                    ? Image.asset(siswi.photoAsset!, fit: BoxFit.cover)
                    : Center(
                        child: Text(
                          siswi.initials,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
              ),
              Positioned(
                right: -1,
                bottom: -1,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primaryBlue, width: 2),
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    size: 11,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          Column(
            children: [
              Text(
                siswi.nama,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 13.5,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${siswi.kelas} • Kamar ${siswi.kamar}',
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white.withAlpha(225),
                  fontSize: 9.5,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 3.5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.background.withAlpha(155),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '${checkup.kondisiUmum} • IMT ${checkup.imtFormatted}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.statusColor,
    this.unit,
    this.trailingTag,
    this.footerLeft,
    this.footerRight,
    this.progressValue,
  });

  final String label;
  final String value;
  final Color statusColor;
  final String? unit;
  final String? trailingTag;
  final String? footerLeft;
  final String? footerRight;
  final double? progressValue;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
      decoration: BoxDecoration(
        gradient: AppColors.matteCardGradient,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: textTheme.labelSmall?.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 10,
                ),
              ),
              if (trailingTag != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 1.5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.statusIdeal.withAlpha(28),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    trailingTag!,
                    style: const TextStyle(
                      color: AppColors.statusIdeal,
                      fontSize: 8.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                )
              else
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  value,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 19,
                    letterSpacing: -0.4,
                  ),
                ),
                if (unit != null) ...[
                  const SizedBox(width: 3),
                  Text(
                    unit!,
                    style: textTheme.labelSmall?.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (progressValue != null)
            Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '90/60',
                      style: TextStyle(color: AppColors.textMuted, fontSize: 8),
                    ),
                    Text(
                      'Normal',
                      style: TextStyle(
                        color: AppColors.statusIdeal,
                        fontSize: 8.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '120/80',
                      style: TextStyle(color: AppColors.textMuted, fontSize: 8),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: progressValue,
                    minHeight: 4,
                    backgroundColor: AppColors.surfaceInput,
                    valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                  ),
                ),
              ],
            )
          else if (footerLeft != null)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  footerLeft!,
                  style: textTheme.labelSmall?.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 8.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (footerRight != null)
                  Text(
                    footerRight!,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _VitalCard extends StatelessWidget {
  const _VitalCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.statusColor,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        gradient: AppColors.matteCardGradient,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, size: 12, color: AppColors.accentBlue),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelSmall?.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 9,
                  ),
                ),
              ),
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: statusColor,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w800,
                fontSize: 13.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.siswi,
    required this.bulan,
    required this.tahun,
  });

  final PosterSiswiOption siswi;
  final String bulan;
  final String tahun;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.event_busy_rounded,
            color: AppColors.statusWatch,
            size: 32,
          ),
          const SizedBox(height: 12),
          Text(
            'Data Pemeriksaan Belum Tersedia',
            textAlign: TextAlign.center,
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            'Belum ada hasil cek bulanan untuk ${siswi.nama} pada periode $bulan $tahun.',
            textAlign: TextAlign.center,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}
