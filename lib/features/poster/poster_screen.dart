import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/poster/widgets/poster_dialogs.dart';
import 'package:flutter_application_1/features/poster/widgets/poster_file_exporter.dart';
import 'package:flutter_application_1/features/poster/widgets/poster_sheets.dart';

import 'models/poster_model.dart';
import 'widgets/poster_download_button.dart';
import 'widgets/poster_filter_card.dart';
import 'widgets/poster_header_widget.dart';
import 'widgets/poster_missing_banner.dart';
import 'widgets/poster_preview_glass_box.dart';

class PosterScreen extends StatefulWidget {
  const PosterScreen({super.key});

  @override
  State<PosterScreen> createState() => _PosterScreenState();
}

class _PosterScreenState extends State<PosterScreen> {
  // TODO [BACKEND]: Ambil daftar siswi dari Firestore/repository.
  final _daftarSiswi = PosterSiswiOption.dummyList;
  final _posterBoundaryKey = GlobalKey();
  late final TextEditingController _catatanController;

  late PosterSiswiOption _siswi;
  String _bulan = 'Oktober';
  String _tahun = '2026';
  bool _isExporting = false;

  // TODO [BACKEND]: Query pemeriksaan bulanan berdasarkan siswiId, bulan, dan tahun dari Firestore.
  PosterCheckupRecord? get _checkup => PosterSiswiOption.findCheckup(
    siswiId: _siswi.id,
    bulan: _bulan,
    tahun: _tahun,
  );

  @override
  void initState() {
    super.initState();
    _siswi = _daftarSiswi.first;
    _catatanController = TextEditingController();
    _syncFilter(notify: false);
  }

  @override
  void dispose() {
    _catatanController.dispose();
    super.dispose();
  }

  void _syncFilter({bool notify = true}) {
    final record = _checkup;
    _catatanController.text = record?.catatanDefault ?? '';
    if (record == null && notify && mounted) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              'Data ${_siswi.nama} untuk $_bulan $_tahun belum ada.',
            ),
          ),
        );
    }
  }

  void _updateFilter({PosterSiswiOption? siswi, String? bulan, String? tahun}) {
    setState(() {
      if (siswi != null) _siswi = siswi;
      if (bulan != null) _bulan = bulan;
      if (tahun != null) _tahun = tahun;
      _syncFilter();
    });
  }

  Future<void> _onPickSiswi() async {
    final picked = await PosterSheets.pickSiswi(
      context: context,
      daftarSiswi: _daftarSiswi,
      selectedSiswi: _siswi,
    );
    if (picked != null && picked.id != _siswi.id) {
      _updateFilter(siswi: picked);
    }
  }

  // TODO [BACKEND]: Hubungkan share ke service share file PNG/PDF.
  void _onShare() {
    if (_checkup == null) {
      PosterDialogs.showMissingData(
        context: context,
        siswi: _siswi,
        bulan: _bulan,
        tahun: _tahun,
      );
      return;
    }
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Siap membagikan poster ${_siswi.nama} ($_bulan $_tahun)',
          ),
        ),
      );
  }

  Future<void> _onDownload() async {
    if (_isExporting) return;
    if (_checkup == null) {
      PosterDialogs.showMissingData(
        context: context,
        siswi: _siswi,
        bulan: _bulan,
        tahun: _tahun,
      );
      return;
    }

    final format = await PosterSheets.pickFormat(
      context: context,
      siswi: _siswi,
      bulan: _bulan,
      tahun: _tahun,
    );
    if (format == null || !mounted) return;

    setState(() => _isExporting = true);
    try {
      await PosterFileExporter.export(
        context: context,
        boundaryKey: _posterBoundaryKey,
        siswi: _siswi,
        bulan: _bulan,
        tahun: _tahun,
        format: format,
      );
    } finally {
      if (mounted) setState(() => _isExporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final record = _checkup;
    final hasData = record != null;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 110),
          children: [
            PosterHeaderWidget(onShareTap: _onShare),
            const SizedBox(height: 16),
            PosterFilterCard(
              selectedSiswi: _siswi,
              selectedBulan: _bulan,
              selectedTahun: _tahun,
              catatanController: _catatanController,
              hasCheckupData: hasData,
              onSiswiTap: _onPickSiswi,
              onBulanChanged: (v) {
                if (v != null && v != _bulan) _updateFilter(bulan: v);
              },
              onTahunChanged: (v) {
                if (v != null && v != _tahun) _updateFilter(tahun: v);
              },
              onCatatanChanged: (_) => setState(() {}),
            ),
            if (!hasData) ...[
              const SizedBox(height: 12),
              PosterMissingBanner(
                namaSiswi: _siswi.nama,
                bulan: _bulan,
                tahun: _tahun,
              ),
            ],
            const SizedBox(height: 16),
            PosterPreviewGlassBox(
              siswi: _siswi,
              bulan: _bulan,
              tahun: _tahun,
              checkup: record,
              catatanUstadzah: _catatanController.text,
              posterBoundaryKey: _posterBoundaryKey,
            ),
            const SizedBox(height: 16),
            PosterDownloadButton(
              enabled: hasData,
              isLoading: _isExporting,
              onPressed: _onDownload,
            ),
          ],
        ),
      ),
    );
  }
}
