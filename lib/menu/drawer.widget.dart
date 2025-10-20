import 'package:flutter/material.dart';
import '../config/global.params.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  // 🔹 Fonction de déconnexion
  Future<void> _deconnexion(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('connecte', false);
    Navigator.pushNamedAndRemoveUntil(context, '/authentification', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          // 🔹 En-tête avec photo de profil et nom
          const UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            accountName: Text(
              'Kaouther Boussetta', // ✏️ Ton nom ou celui du user
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            accountEmail: Text('boussettakaouther40@gmail.com'),
            currentAccountPicture: CircleAvatar(
              backgroundImage: AssetImage('assets/images/profil.jpg'), // ✅ Image de profil
            ),
          ),

          // 🔹 Génération du menu depuis GlobalParams
          ...GlobalParams.menu.map((item) {
            return ListTile(
              leading: Icon(item['icon'], color: Colors.blue),
              title: Text(item['title']),
              onTap: () {
                Navigator.pop(context); // Ferme le Drawer

                if (item['title'] == 'Déconnexion') {
                  _deconnexion(context);
                } else {
                  Navigator.pushNamed(context, item['route']);
                }
              },
            );
          }).toList(),
        ],
      ),
    );
  }
}
