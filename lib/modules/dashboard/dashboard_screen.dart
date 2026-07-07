import 'package:flutter/material.dart';
import '../../core/utils/local_storage.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard VisualGo'),
        actions: [
          FutureBuilder<String?>(
            future: LocalStorage.getEquipo(),
            builder: (context, snapshot) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Center(
                  child: Text(
                    'Equipo: ${snapshot.data ?? "..."}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: const Center(
        child: Text('Aquí construiremos las métricas del Módulo 1.'),
      ),
    );
  }
}
