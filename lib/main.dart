import 'package:flutter/material.dart';
import 'core/utils/local_storage.dart';
import 'modules/onboarding/equipo_selection_screen.dart';
import 'modules/dashboard/dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Verificamos si ya hay un equipo guardado en este teléfono
  String? equipoGuardado = await LocalStorage.getEquipo();

  runApp(MyApp(isEquipoConfigured: equipoGuardado != null));
}

class MyApp extends StatelessWidget {
  final bool isEquipoConfigured;
  const MyApp({super.key, required this.isEquipoConfigured});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VisualGo App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: isEquipoConfigured ? const DashboardScreen() : const EquipoSelectionScreen(),
    );
  }
}