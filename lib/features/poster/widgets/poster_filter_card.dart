import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../models/poster_model.dart';

class PosterFilterCard extends StatelessWidget {
  const PosterFilterCard({
    super.key,
    required this.selectedSiswi,
    required this.selectedBulan,
    required this.selectedTahun,
    required this.catatanController,
    required this.hasCheckupData,
    required this.onSiswiTap,
    required this.onBulanChanged,
    required this.onTahunChanged,
    required this.onCatatanChanged,
  });

  final PosterSiswiOption selectedSiswi;
  final String selectedBulan;
  final String selectedTahun;
  final TextEditingController catatanController;
  final bool hasCheckupData;
  final VoidCallback onSiswiTap;
  final ValueChanged<String?> onBulanChanged;
  final ValueChanged<String?> onTahunChanged;
  final ValueChanged<String> onCatatanChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: context.gradients.matteCard,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pilih Siswi & Periode Pemeriksaan',
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 14.5,
            ),
          ),
          const SizedBox(height: 14),

          // Field Siswi
          const _FieldLabel('Siswi'),
          const SizedBox(height: 6),
          Material(
            color: AppColors.surfaceInput,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              onTap: onSiswiTap,
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 11,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue.withAlpha(45),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.accentBlue.withAlpha(110),
                        ),
                      ),
                      child: Text(
                        selectedSiswi.initials,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        selectedSiswi.displayLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: AppColors.textSecondary,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Field Bulan & Tahun sejajar
          Row(
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _FieldLabel('Bulan'),
                    const SizedBox(height: 6),
                    _CompactDropdown(
                      value: selectedBulan,
                      items: PosterSiswiOption.daftarBulan,
                      onChanged: onBulanChanged,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _FieldLabel('Tahun'),
                    const SizedBox(height: 6),
                    _CompactDropdown(
                      value: selectedTahun,
                      items: PosterSiswiOption.daftarTahun,
                      onChanged: onTahunChanged,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Form Catatan Ustadzah
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const _FieldLabel('Catatan Ustadzah'),
              Text(
                '${catatanController.text.length}/200',
                style: textTheme.labelSmall?.copyWith(
                  color: AppColors.textMuted,
                  fontSize: 11,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          TextField(
            controller: catatanController,
            enabled: hasCheckupData,
            maxLength: 200,
            minLines: 2,
            maxLines: 3,
            onChanged: onCatatanChanged,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 13.5,
              height: 1.4,
            ),
            decoration: InputDecoration(
              counterText: '',
              hintText: hasCheckupData
                  ? 'Tulis catatan kesehatan siswi untuk wali...'
                  : 'Pilih periode yang memiliki data pemeriksaan terlebih dahulu',
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.labelMedium?.copyWith(
        color: AppColors.textSecondary,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class _CompactDropdown extends StatelessWidget {
  const _CompactDropdown({
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.surfaceInput,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          dropdownColor: AppColors.surfaceNav,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.textSecondary,
            size: 20,
          ),
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
          items: items
              .map(
                (item) =>
                    DropdownMenuItem<String>(value: item, child: Text(item)),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
