import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          _item(context, "Ver Hot Leads", '/hot_leads'),
          _item(context, "Administración de stock", '/dashboard'),
          _item(context, "Ver demanda ahora", '/dashboard'),
          _item(context, "Administra tus redes", '/dashboard'),
          _item(context, "Monitorea tus KPI", '/dashboard'),
          _item(context, "Configuración", '/dashboard'),
        ],
      ),
    );
  }

  Widget _item(BuildContext context, String title, String route) {
    return ListTile(
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        Navigator.pushNamed(context, route);
      },
    );
  }
}