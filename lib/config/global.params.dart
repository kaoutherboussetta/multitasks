import 'package:flutter/material.dart';

class GlobalParams {
  static List<Map<String, dynamic>> menu = [
    {'title': 'Accueil', 'icon': Icons.home, 'route': '/home'},
    {'title': 'Météo', 'icon': Icons.cloud, 'route': '/meteo'},
    {'title': 'Maps', 'icon': Icons.map, 'route': '/maps'},
    {'title': 'Contacts', 'icon': Icons.contact_page, 'route': '/contact'},
    {'title': 'Messenger', 'icon': Icons.message, 'route': '/messenger'},
    {'title': 'ChatBot', 'icon': Icons.chat_bubble, 'route': '/chatbot'},
    {'title': 'Paramètres', 'icon': Icons.settings, 'route': '/parametres'},
    {'title': 'Déconnexion', 'icon': Icons.logout, 'route': '/authentification'},
  ];

  static List<Map<String, dynamic>> accueil = [
    {'image': 'images/meteo.png', 'route': '/meteo'},
    {'image': 'images/maps.jpg', 'route': '/maps'},
    {'image': 'images/contact.png', 'route': '/contact'},
    {'image': 'images/messanger.png', 'route': '/messenger'},
    {'image': 'images/chatbot.webp', 'route': '/chatbot'},
    {'image': 'images/parametre.png', 'route': '/parametres'},
  ];
}
