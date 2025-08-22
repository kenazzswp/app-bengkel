import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://10.0.2.2:8000"; 
  // Android Emulator
  // iOS pakai http://127.0.0.1:8000
  // HP asli pakai http://IP-LAPTOP:8000

  static Future<String> addVehicle({
    required String plate,
    required String owner,
    required String model,
    required String status,
    required String notes,
  }) async {
    final uri = Uri.parse("$baseUrl/vehicles");
    final response = await http.post(
      uri,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "plate": plate,
        "owner": owner,
        "model": model,
        "status": status,
        "notes": notes,
      }),
    );

    if (response.statusCode == 200) {
      return "✅ Berhasil: ${response.body}";
    } else {
      return "❌ Gagal (${response.statusCode}): ${response.body}";
    }
  }

  static Future<List<dynamic>> getVehicles() async {
    final uri = Uri.parse("$baseUrl/vehicles");
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return jsonDecode(response.body); // list kendaraan
    } else {
      throw Exception("Gagal ambil data (${response.statusCode}): ${response.body}");
    }
  }

  /// UPDATE - Update kendaraan by id
  static Future<String> updateVehicle(int id, {
    required String plate,
    required String owner,
    required String model,
    required String status,
    required String notes,
  }) async {
    final uri = Uri.parse("$baseUrl/vehicles/$id");
    final response = await http.put(
      uri,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "plate": plate,
        "owner": owner,
        "model": model,
        "status": status,
        "notes": notes,
      }),
    );

    if (response.statusCode == 200) {
      return "✅ Update Berhasil: ${response.body}";
    } else {
      return "❌ Update Gagal (${response.statusCode}): ${response.body}";
    }
  }

  /// DELETE - Hapus kendaraan by id
  static Future<String> deleteVehicle(int id) async {
    final uri = Uri.parse("$baseUrl/vehicles/$id");
    final response = await http.delete(uri);

    if (response.statusCode == 200) {
      return "✅ Hapus Berhasil";
    } else {
      return "❌ Hapus Gagal (${response.statusCode}): ${response.body}";
    }
  }
}
