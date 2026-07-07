import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static const String _keyEquipo = 'equipo_responsable';

  // Guardar el equipo (Isabella o Victor)
  static Future<void> saveEquipo(String equipo) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyEquipo, equipo);
  }

  // Obtener el equipo guardado
  static Future<String?> getEquipo() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyEquipo);
  }
}