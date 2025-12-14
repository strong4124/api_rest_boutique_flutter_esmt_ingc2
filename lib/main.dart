import 'package:apptest3/pages/page_accueil.dart';
//import 'package:apptest3/pages/page_compteur.dart';
import 'package:apptest3/utils/app_constant.dart';
import 'package:apptest3/utils/routeur.dart';
import 'package:apptest3/utils/theme_perso.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MonAppli());
}

class MonAppli extends StatelessWidget { // la methode build permet de construire l'interface utilisateur
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.nomDeLApplication,
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system, // perdecter le mode utiliser par l'utilisateur
      theme: ThemePerso.modeclair, // l'attribut theme permet de definir le theme de l'application en mode clair
      darkTheme: ThemePerso.modeSombre, // l'attribut darkTheme permet dedefinir les couleurs en mode sombre
     
initialRoute: Routeur.routeInitiale,
onUnknownRoute:(settings) => 
MaterialPageRoute( builder: (context) => PageAcceuil()), // page a afficher si la route n'existe pas
      routes: Routeur.routes,
    );
  }
}

