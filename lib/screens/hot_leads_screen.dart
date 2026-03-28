import 'package:flutter/material.dart';
import '../widgets/custom_drawer.dart';

class HotLeadsScreen extends StatelessWidget {
  const HotLeadsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final leads = List.generate(15, (index) {
      return {
        "producto": "Producto $index",
        "interesado": "Cliente $index",
        "fuente": "WhatsApp",
        "fecha": "2026-03-19 12:30"
      };
    });

    return Scaffold(
      drawer: const CustomDrawer(),
      appBar: AppBar(
        title: const Text("Hot Leads"),
      ),
      body: SingleChildScrollView(
        child: DataTable(
          columns: const [
            DataColumn(label: Text("Producto")),
            DataColumn(label: Text("Interesado")),
            DataColumn(label: Text("Fuente")),
            DataColumn(label: Text("Fecha")),
            DataColumn(label: Text("")),
          ],
          rows: leads.map((lead) {
            return DataRow(cells: [
              DataCell(Text(lead["producto"]!)),
              DataCell(Text(lead["interesado"]!)),
              DataCell(Text(lead["fuente"]!)),
              DataCell(Text(lead["fecha"]!)),
              DataCell(
                IconButton(
                  icon: const Icon(Icons.chat, color: Colors.green),
                  onPressed: () {},
                ),
              ),
            ]);
          }).toList(),
        ),
      ),
    );
  }
}