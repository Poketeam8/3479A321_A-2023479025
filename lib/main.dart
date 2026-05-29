import 'package:flutter/material.dart';
import 'ui/screens/menu_screen.dart';
import 'ui/screens/history_screen.dart';
import 'ui/screens/minesweeper_screen.dart';
import 'ui/screens/about.dart';
import 'package:provider/provider.dart';
import 'viewmodels/game_view_model.dart';
import 'core/services/storage_service.dart';
import 'ui/screens/settings_screen.dart';
import 'viewmodels/settings_view_model.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await StorageService.init();

  runApp(

    MultiProvider(

      providers: [

        ChangeNotifierProvider(
          create: (_) => SettingsViewModel(),
        ),

      ],

      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Buscaminas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 116, 75, 37),
          primary: const Color.fromARGB(255, 165, 128, 49),
          secondary: const Color.fromARGB(255, 124, 69, 32),
        ),
        scaffoldBackgroundColor: const Color.fromARGB(255, 78, 43, 62),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500),
        ),
        useMaterial3: true,
      ),

      initialRoute: '/menu',

      routes: {
        '/menu': (context) => const MenuScreen(),
        '/game': (context) {

          final args =
              ModalRoute.of(context)!
                  .settings
                  .arguments as Map<String, dynamic>;

          return ChangeNotifierProvider(

            create: (_) => GameViewModel(
              gridSize: args['gridSize'],
            ),

            child: const MinesweeperScreen(),
          );
        },
        '/history': (context) => const HistoryScreen(),
        '/about': (context) => const AboutScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}
