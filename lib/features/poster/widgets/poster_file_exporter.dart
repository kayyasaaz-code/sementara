import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_application_1/features/poster/widgets/poster_dialogs.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../models/poster_model.dart';

class PosterFileExporter {
  const PosterFileExporter._();

  // TODO [BACKEND]: Hubungkan penyimpanan file ini ke Firebase Storage / galeri publik jika diperlukan.
  static Future<void> export({
    required BuildContext context,
    required GlobalKey boundaryKey,
    required PosterSiswiOption siswi,
    required String bulan,
    required String tahun,
    required PosterDownloadFormat format,
  }) async {
    final boundary =
        boundaryKey.currentContext?.findRenderObject()
            as RenderRepaintBoundary?;
    if (boundary == null) return;

    await WidgetsBinding.instance.endOfFrame;
    final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
    final ByteData? data = await image.toByteData(
      format: ui.ImageByteFormat.png,
    );
    if (data == null) return;

    final pngBytes = data.buffer.asUint8List();
    final isPdf = format == PosterDownloadFormat.pdf;
    final bytes = isPdf ? await _toPdf(pngBytes) : pngBytes;
    final fileName = _buildFileName(siswi.nama, bulan, tahun, isPdf);

    final Directory dir = Platform.isAndroid
        ? (await getExternalStorageDirectory() ??
              await getApplicationDocumentsDirectory())
        : await getApplicationDocumentsDirectory();

    final filePath = '${dir.path}/$fileName';
    await File(filePath).writeAsBytes(bytes, flush: true);

    if (!context.mounted) return;
    PosterDialogs.showDownloadSuccess(
      context: context,
      formatLabel: isPdf ? 'PDF' : 'PNG',
      fileName: fileName,
      filePath: filePath,
    );
  }

  static Future<Uint8List> _toPdf(Uint8List pngBytes) async {
    final doc = pw.Document();
    final img = pw.MemoryImage(pngBytes);
    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (_) => pw.Center(child: pw.Image(img, fit: pw.BoxFit.contain)),
      ),
    );
    return doc.save();
  }

  static String _buildFileName(
    String nama,
    String bulan,
    String tahun,
    bool isPdf,
  ) {
    final slug = nama
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'^_|_$'), '');
    return 'poster_${slug}_${bulan.toLowerCase()}_$tahun.${isPdf ? 'pdf' : 'png'}';
  }
}
