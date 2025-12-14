import 'package:flutter/material.dart';

abstract class ThemePerso {

static final modeclair = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.white,
    primary: Colors.pink, // 
    secondary: Colors.pink.shade800,
    tertiary: Colors.amber, // couleur tertiaire des elements de l'interface 
    error: Colors.red, // couleur pour les messages d'erreur
  ),

  useMaterial3: true, // permet d'utiliser lescouleurs plus fuide le design materiel 3
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.green,
    foregroundColor: Colors.white,
    centerTitle: true,
  ),

// style pour les textes de l'application
  textTheme: TextTheme(
    titleLarge: TextStyle(
      color: Colors.black,
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),

    titleMedium: TextStyle(
      fontSize: 20,
      color: Colors.black,
    ),

headlineSmall: TextStyle(
      fontSize: 16,
       color: Colors.black,
      fontWeight: FontWeight.w600

  ),

  headlineMedium: TextStyle(
      fontSize: 18,
        color: Colors.black,
      fontWeight: FontWeight.w700

), 

 headlineLarge: TextStyle(
      fontSize: 22,
      color: Colors.deepPurple,
      fontWeight: FontWeight.w800
  ),

bodyLarge: TextStyle(
      fontSize: 14,
      color: Colors.deepPurple,
      fontWeight: FontWeight.w400

  ),

  bodyMedium: TextStyle(
      fontSize: 16,
      color: Colors.black,
      fontWeight: FontWeight.w500

  ),

  bodySmall: TextStyle(
      fontSize: 12,
      color: Colors.black,
      fontWeight: FontWeight.normal,
    ),



),
);

// config mode sombre


static final modeSombre = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.black,
    primary: Colors.pink, // 
    secondary: Colors.pink.shade800,
    tertiary: Colors.amber, // couleur tertiaire des elements de l'interface 
    error: Colors.red, // couleur pour les messages d'erreur
    brightness: Brightness.dark,
  ),

  useMaterial3: true, // permet d'utiliser lescouleurs plus fuide le design materiel 3
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.green,
    foregroundColor: Colors.white,
    centerTitle: true,
  ),
  textTheme: TextTheme(
    titleLarge: TextStyle(
      color: Colors.black,
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),

    titleMedium: TextStyle(
      fontSize: 20,
      color: Colors.white,
    ),
headlineSmall: TextStyle( // LES PETITS TITRES COMME H4 EN HTML
      fontSize: 16,
       color: Colors.white,
      fontWeight: FontWeight.w600
),

  headlineMedium: TextStyle( // LES TITRES MOINS IMPORTANTS COMME H3 EN HTML
      fontSize: 18,
        color: Colors.white,
      fontWeight: FontWeight.w700

), 

 headlineLarge: TextStyle( // LES TITRES LES PLUS IMPORTANTS COMME H1 EN HTML
      fontSize: 22,
      color: Colors.amber,
      fontWeight: FontWeight.w800
  ),


 bodyLarge: TextStyle( // GRAND TEXTE
      fontSize: 14,
      color: Colors.amber,
      fontWeight: FontWeight.w400

  ),

  bodyMedium: TextStyle( // TEXTE NORMAL
      fontSize: 16,
      color: Colors.white,
      fontWeight: FontWeight.w500

  ),

  bodySmall: TextStyle( // PETIT TEXTE
      fontSize: 12,
      color: Colors.white,
      fontWeight: FontWeight.normal,
    ),

)
);

}