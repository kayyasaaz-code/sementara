import 'package:flutter/foundation.dart';

enum PosterDownloadFormat { png, pdf }

@immutable
class PosterCheckupRecord {
  const PosterCheckupRecord({
    required this.siswiId,
    required this.bulan,
    required this.tahun,
    required this.tanggalCek,
    required this.beratKg,
    required this.tinggiCm,
    required this.tekananDarah,
    required this.spo2,
    required this.suhuCelsius,
    required this.nadiBpm,
    required this.kondisiUmum,
    required this.catatanDefault,
    this.selisihBeratKg = 0,
  });

  final String siswiId;
  final String bulan;
  final String tahun;
  final String tanggalCek;
  final double beratKg;
  final int tinggiCm;
  final String tekananDarah;
  final int spo2;
  final double suhuCelsius;
  final int nadiBpm;
  final String kondisiUmum; // Sehat | Pantau | Istirahat
  final String catatanDefault;
  final double selisihBeratKg;

  double get imt {
    final tinggiMeter = tinggiCm / 100.0;
    if (tinggiMeter <= 0) return 0;
    return beratKg / (tinggiMeter * tinggiMeter);
  }

  String get imtFormatted => imt.toStringAsFixed(1).replaceAll('.', ',');

  String get beratFormatted =>
      '${beratKg.toStringAsFixed(1).replaceAll('.', ',')} kg';

  String get selisihBeratFormatted {
    final sign = selisihBeratKg >= 0 ? '+' : '';
    return '$sign${selisihBeratKg.toStringAsFixed(1).replaceAll('.', ',')} kg';
  }

  String get suhuFormatted =>
      '${suhuCelsius.toStringAsFixed(1).replaceAll('.', ',')}°C';
}

@immutable
class PosterSiswiOption {
  const PosterSiswiOption({
    required this.id,
    required this.nama,
    required this.nis,
    required this.kelas,
    required this.kamar,
    this.photoAsset,
  });

  final String id;
  final String nama;
  final String nis;
  final String kelas;
  final String kamar;
  final String? photoAsset;

  String get displayLabel => '$nama ($kelas)';

  String get initials {
    final parts = nama.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'S';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts[1][0]}'.toUpperCase();
  }

  // TODO [BACKEND]: Ganti dummyList dengan data daftar siswi aktif dari endpoint/repository backend.
  static const List<PosterSiswiOption> dummyList = [
    PosterSiswiOption(
      id: '1',
      nama: 'Nadine Malca',
      nis: '12345678',
      kelas: '11 DKV',
      kamar: 'Khaulah 2.3',
    ),
    PosterSiswiOption(
      id: '2',
      nama: 'Faiha Nabila',
      nis: '12345679',
      kelas: '11 RPL',
      kamar: 'Khadijah 2.2',
    ),
    PosterSiswiOption(
      id: '3',
      nama: 'Khansa Azzahra',
      nis: '12345680',
      kelas: '10 TKJ',
      kamar: 'Khaulah 1.1',
    ),
  ];

  // TODO [BACKEND]: Ganti dummyCheckups dengan hasil query pemeriksaan bulanan berdasarkan siswiId, bulan, dan tahun.
  static const List<PosterCheckupRecord> dummyCheckups = [
    PosterCheckupRecord(
      siswiId: '1',
      bulan: 'Oktober',
      tahun: '2026',
      tanggalCek: '14 Okt 2026',
      beratKg: 46.0,
      tinggiCm: 156,
      tekananDarah: '111/72',
      spo2: 98,
      suhuCelsius: 36.4,
      nadiBpm: 86,
      kondisiUmum: 'Sehat',
      catatanDefault: 'Dalam keadaan sehat dan baik-baik saja.',
      selisihBeratKg: 0.4,
    ),
    PosterCheckupRecord(
      siswiId: '1',
      bulan: 'November',
      tahun: '2026',
      tanggalCek: '12 Nov 2026',
      beratKg: 46.4,
      tinggiCm: 156,
      tekananDarah: '112/74',
      spo2: 99,
      suhuCelsius: 36.5,
      nadiBpm: 84,
      kondisiUmum: 'Sehat',
      catatanDefault:
          'Kondisi fisik stabil dan nafsu makan terjaga dengan baik.',
      selisihBeratKg: 0.4,
    ),
    PosterCheckupRecord(
      siswiId: '1',
      bulan: 'Desember',
      tahun: '2026',
      tanggalCek: '10 Des 2026',
      beratKg: 46.8,
      tinggiCm: 157,
      tekananDarah: '110/70',
      spo2: 98,
      suhuCelsius: 36.3,
      nadiBpm: 82,
      kondisiUmum: 'Sehat',
      catatanDefault: 'Pertahankan pola istirahat cukup menjelang ujian akhir.',
      selisihBeratKg: 0.4,
    ),
    PosterCheckupRecord(
      siswiId: '2',
      bulan: 'Desember',
      tahun: '2026',
      tanggalCek: '11 Des 2026',
      beratKg: 49.0,
      tinggiCm: 158,
      tekananDarah: '115/76',
      spo2: 99,
      suhuCelsius: 36.5,
      nadiBpm: 80,
      kondisiUmum: 'Sehat',
      catatanDefault: 'Kondisi sehat, hidrasi dan aktivitas olahraga teratur.',
      selisihBeratKg: 0.3,
    ),
    PosterCheckupRecord(
      siswiId: '3',
      bulan: 'Desember',
      tahun: '2026',
      tanggalCek: '11 Des 2026',
      beratKg: 42.8,
      tinggiCm: 154,
      tekananDarah: '104/68',
      spo2: 98,
      suhuCelsius: 36.7,
      nadiBpm: 88,
      kondisiUmum: 'Pantau',
      catatanDefault:
          'Perlu tambahan asupan nutrisi dan istirahat lebih teratur.',
      selisihBeratKg: -0.2,
    ),
  ];

  // TODO [BACKEND]: Pindahkan/sambungkan pencarian record ini ke service/repository data pemeriksaan dari backend.
  static PosterCheckupRecord? findCheckup({
    required String siswiId,
    required String bulan,
    required String tahun,
  }) {
    for (final item in dummyCheckups) {
      if (item.siswiId == siswiId &&
          item.bulan == bulan &&
          item.tahun == tahun) {
        return item;
      }
    }
    return null;
  }

  static const List<String> daftarBulan = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  static const List<String> daftarTahun = ['2025', '2026', '2027'];
}
