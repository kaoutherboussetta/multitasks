import 'package:flutter/material.dart';
import '../menu/drawer.widget.dart';

class MeteoPage extends StatelessWidget {
  const MeteoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('paramètres'),
        backgroundColor: Colors.blue,
      ),
      drawer: const MyDrawer(),
      body: const Center(
        child: Text('Page paramètres', style: TextStyle(fontSize: 22)),
      ),
    );
  }
}
