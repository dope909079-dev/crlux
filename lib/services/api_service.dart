import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = "https://crlux.lmotos.com/api";

  // 🔐 LOGIN
  static Future<bool> login(String email, String password) async {
  print("INTENTANDO LOGIN...");
  print("URL: $baseUrl/login_user.php");

  try {
    final response = await http
        .post(
          Uri.parse("$baseUrl/login_user.php"),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            "email": email,
            "password": password,
          }),
        )
        .timeout(const Duration(seconds: 10));

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    final data = jsonDecode(response.body);

    if (data["success"]) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("token", "tokenvalido");//data["token"]
      await prefs.setString("user", jsonEncode(data["user"]));
      return true;
    }

    return false;

  } catch (e) {
    print("ERROR REAL: $e"); // 🔥 AQUÍ VERÁS EL PROBLEMA REAL
    return false;
  }
}

  // 🔑 OBTENER TOKEN
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  // 🔒 REQUEST PROTEGIDO
  static Future<http.Response> getUsers() async {
    final token = await getToken();

    return await http.get(
      Uri.parse("$baseUrl/get_users.php"),
      headers: {
        "Authorization": "Bearer $token",
      },
    );
  }

  // 🚪 LOGOUT
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("token");
  }


  static Future<Map<String, dynamic>?> getKpis() async {
  final prefs = await SharedPreferences.getInstance();
  final userString = prefs.getString("user");
print(userString);
  if (userString == null) return null;

  final user = jsonDecode(userString);
  final id_user = user["id_user"];
  print(id_user);
  final response = await http.post(
    Uri.parse("$baseUrl/get_kpis.php"),
    headers: {
      "Content-Type": "application/json",
    },
    body: jsonEncode({
      "id_user": id_user,
    }),
  );

  print("BODY RAW: ${response.body}"); // 🔥 debug

  if (response.statusCode == 200) {
    return jsonDecode(response.body)["data"];
  }

  return null;
}

}

