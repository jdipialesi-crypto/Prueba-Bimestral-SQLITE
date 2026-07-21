import 'package:flutter/material.dart';
import 'db_init.dart';
import 'pages/vehicle_list.dart';
import 'services/vehicle_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  initDatabase();
  await VehicleService().seedVehicles();

  runApp(const MyApp());
}

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp(
          title: 'Concesionario Premium',
          debugShowCheckedModeBanner: false,
          themeMode: currentMode,
          theme: ThemeData(
            brightness: Brightness.light,
            primaryColor: Colors.deepPurpleAccent,
            scaffoldBackgroundColor: const Color(0xFFF4F6F8), // Blanco un poquito más cálido para contraste
            cardColor: Colors.white,
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
              elevation: 0,
              iconTheme: IconThemeData(color: Colors.black87),
              titleTextStyle: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 20),
            ),
            colorScheme: ColorScheme.light(
              primary: Colors.deepPurpleAccent,
              secondary: Colors.amber.shade600,
              surface: Colors.white,
            ),
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            primaryColor: Colors.tealAccent.shade400,
            scaffoldBackgroundColor: const Color(0xFF0F172A), // Slate 900
            cardColor: const Color(0xFF1E293B), // Slate 800
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF0F172A),
              elevation: 0,
              iconTheme: IconThemeData(color: Colors.white),
              titleTextStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
            ),
            colorScheme: ColorScheme.dark(
              primary: Colors.tealAccent.shade400,
              secondary: Colors.tealAccent.shade200,
              surface: const Color(0xFF1E293B),
            ),
          ),
          home: const VehicleListPage(),
        );
      },
    );
  }
}
