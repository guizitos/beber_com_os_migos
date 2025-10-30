import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'providers/game_controller.dart';
import 'services/data_repository.dart';
import 'screens/home_screen.dart';
import 'screens/splash_screen.dart';
import 'theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(DevicePreview(
    enabled: !kReleaseMode,
    builder: (context) => const MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final DataRepository _repo = DataRepository();
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    await _repo.load();
    if (mounted) setState(() => _loaded = true);
  }

  @override
  Widget build(BuildContext context) {
    final light = appTheme(brightness: Brightness.light).copyWith(
      textTheme: GoogleFonts.poppinsTextTheme(),
    );
    final dark = appTheme(brightness: Brightness.dark).copyWith(
      textTheme: GoogleFonts.poppinsTextTheme(ThemeData(brightness: Brightness.dark).textTheme),
    );

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GameController()),
      ],
      child: MaterialApp(
        title: 'Bebedeira com Amigos',
        theme: light,
        darkTheme: dark,
        themeMode: ThemeMode.system,
        builder: DevicePreview.appBuilder,
        home: _loaded ? HomeScreen(repo: _repo) : const SplashScreen(),
      ),
    );
  }
}
