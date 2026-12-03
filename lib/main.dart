import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/poster/poster_screen.dart';

// Jika ingin mengetes modul lain sementara, cukup ganti widget pada `home:` di bawah:
// import 'features/pantau/pantau_screen.dart';
// import 'features/siswi/siswi_screen.dart';
// import 'features/home/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GardaApp());
}

class GardaApp extends StatelessWidget {
  const GardaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Garda',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      home: const PosterScreen(),
    );
  }
}
