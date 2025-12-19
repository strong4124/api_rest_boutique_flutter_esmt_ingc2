import 'package:apptest3/pages/page_accueil.dart';
import 'package:apptest3/pages/page_boutique.dart';
import 'package:apptest3/pages/page_compteur.dart';
import 'package:apptest3/pages/page_detail_profil.dart';
import 'package:flutter/material.dart';

abstract class Routeur{
  static const String routeInitiale = '/page-compteur'; // la route initiale de l'application
  // utiliser des tirets de 6 pour separer les mots dans une route, recommander pour une bonne pratique
 static  Map<String, WidgetBuilder> routes = {
    "/page-compteur": (context) => PageCompteur(),
    "/page-acceuil": (context) => const PageAcceuil(), // a remplacer par la page d'accueil
     "/page-details-profil": (context) => const PageDetailsProfil(),
     
     "/page-boutique": (context) => const PageBoutique(),
       //"/page-boutique": (context) => const PageAcceuil(),
  };







}