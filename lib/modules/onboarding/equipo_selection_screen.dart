import 'package:flutter/material.dart';
import '../../core/utils/local_storage.dart';
import '../dashboard/dashboard_screen.dart';

class EquipoSelectionScreen extends StatelessWidget {
  const EquipoSelectionScreen({super.key});

  void _seleccionarEquipo(BuildContext context, String equipo) async {
    await LocalStorage.saveEquipo(equipo);
    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const DashboardScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '🔷 VISUAL GO 🔷',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Identificación de Dispositivo\n¿Qué equipo utilizará este teléfono?',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 55),
                  backgroundColor: Colors.purple.shade400,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => _seleccionarEquipo(context, 'Isabella'),
                child: const Text(
                  'Equipo Isabella',
                  style: TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 55),
                  backgroundColor: Colors.blue.shade600,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => _seleccionarEquipo(context, 'Victor'),
                child: const Text(
                  'Equipo Victor',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
