import 'package:flutter/material.dart';
import '../menu/drawer.widget.dart';
import '../config/global.params.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page d\'Accueil'),
        backgroundColor: Colors.blue,
      ),
      drawer: const MyDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Center(
          child: Wrap(
            spacing: 20,
            runSpacing: 20,
            children: GlobalParams.accueil.map((item) {
              return InkWell(
                onTap: () {
                  Navigator.pushNamed(context, item['route']);
                },
                child: Image.asset(item['image'], width: 100, height: 100),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
