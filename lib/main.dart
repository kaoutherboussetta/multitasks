import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'pages/inscription.page.dart';
import 'pages/authentification.page.dart';
import 'pages/home.page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized(); // ✅ Important pour utiliser SharedPreferences avant runApp()
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // ✅ Définition des routes
  static final Map<String, WidgetBuilder> routes = {
    '/home': (context) => const HomePage(),
    '/inscription': (context) => const InscriptionPage(),
    '/authentification': (context) => const AuthentificationPage(),
  };

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Auth App',
      routes: routes,
      // ✅ FutureBuilder pour attendre la lecture de SharedPreferences
      home: FutureBuilder<SharedPreferences>(
        future: SharedPreferences.getInstance(),
        builder: (context, snapshot) {
          // Pendant le chargement
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          // Une fois les données récupérées
          if (snapshot.hasData) {
            bool connected = snapshot.data?.getBool('connecte') ?? false;
            return connected
                ? const HomePage()
                : const AuthentificationPage();
          }

          // Si snapshot.hasError ou autre cas inattendu
          return const Scaffold(
            body: Center(child: Text("Erreur de chargement des données")),
          );
        },
      ),
    );
  }
}
