import 'package:crlux/widget/animated_counter.dart';
import 'package:flutter/material.dart';
import '../widgets/custom_drawer.dart';
import '../services/api_service.dart';
import 'login_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int hotLeads = 0;
  int leadsMes = 0;
  String tiempo = "00:00";
  @override
  void initState() {
    super.initState();
    loadKpis();
  }

  void loadKpis() async {
    final data = await ApiService.getKpis();
    print(data);
    if (data != null) {
      setState(() {
        hotLeads = int.parse(data["hot_leads"].toString());
        leadsMes = int.parse(data["leads_mes"].toString());
        tiempo = data["tiempo_respuesta"];
      });
    }
    print(hotLeads);
    print(leadsMes);
  }

  // 🔐 VALIDAR SESIÓN
  void checkSession() async {
    final token = await ApiService.getToken();

    if (token == null) {
      goToLogin();
      return;
    }

    // validar token con backend
    final response = await ApiService.getUsers();

    if (response.statusCode != 200) {
      goToLogin();
    }
  }

  // 🔁 REDIRECCIÓN
  void goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
    );
  }

  // 🚪 LOGOUT
  void logout() async {
    await ApiService.logout();
    goToLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: logout,
          )
        ],
      ),
      body: SafeArea(
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Builder(
                      builder: (context) => IconButton(
                        icon: const Icon(Icons.menu),
                        onPressed: () => Scaffold.of(context).openDrawer(),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const Text(
                  "Bienvenido a tu dashboard usuario.\nAquí hay unos puntos clave.",
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 30),

                _circleStatAnimated("Hot Leads\natender", hotLeads, Colors.red),

                const SizedBox(height: 30),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _circleStat("Tiempo respuesta", tiempo, Colors.red),
                    _circleStatAnimated("Leads del mes", leadsMes, Colors.green),
                  ],
                ),

                const Spacer(),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, '/hot_leads');
                  },
                  child: const Text("Ver todos mis leads"),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget _circleStatAnimated(String title, int value, Color color) {
    return Column(
      children: [
        Text(title, textAlign: TextAlign.center),
        const SizedBox(height: 10),
        CircleAvatar(
          radius: 30,
          backgroundColor: color,
          child: AnimatedCounter(value: value, color: color),
        )
      ],
    );
  }
  Widget _circleStat(String title, String value, Color color) {
    return Column(
      children: [
        Text(title, textAlign: TextAlign.center),
        const SizedBox(height: 10),
        CircleAvatar(
          radius: 30,
          backgroundColor: color,
          child: Text(value,
              style: const TextStyle(color: Colors.white, fontSize: 18)),
        )
      ],
    );
  }
}