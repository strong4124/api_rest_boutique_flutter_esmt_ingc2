import 'package:flutter/material.dart';

class EndDrawerPerso extends StatefulWidget { // Statefulwidget car le drawer peut évoluer c'est à dire que l'on peut ajouter des éléments dynamiquement
  const EndDrawerPerso({super.key});

  @override
  State<EndDrawerPerso> createState() => _EndDrawerPersoState();
}

class _EndDrawerPersoState extends State<EndDrawerPerso> { 
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
      
        children: <Widget>[
          SizedBox(
            height: 120,
            child: DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: Text(
                'Menu',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onPrimary,
                  fontSize: 24,
                ),
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Accueil'),
            onTap: () {
              // Action à effectuer lors du clic sur "Accueil"
              // Navigator.restorablePushNamedAndRemoveUntil permet de naviguer vers une nouvelle page en supprimant toutes les pages précédentes de la pile de navigation
              Navigator.restorablePushNamedAndRemoveUntil(context, "/page-acceuil",
               (predicate) => false); // false permet de supprimer toutes les pages précédentes
            },
          ),
          Divider( // Ligne de séparation personnalisée
color : Theme.of(context).colorScheme.tertiary,
thickness: 2,
          ),
          ListTile(
            leading: Icon(Icons.countertops),
            title: Text('Compteur'),
            onTap: () {
              // Action à effectuer lors du clic sur "Paramètres"
               Navigator.restorablePushNamedAndRemoveUntil(context, "/page-compteur",
               (predicate) => false);
            },
          ),
         /* Divider(
color : Theme.of(context).colorScheme.tertiary,
thickness: 2,
          ),*/

         /* ListTile(
            leading: Icon(Icons.person),
            title: Text('Detail profil'),
            onTap: () {
              // Action à effectuer lors du clic sur "Paramètres"
               Navigator.restorablePushNamedAndRemoveUntil(context, "/page-profil",
               (predicate) => false);
            },
          ),*/

          Divider(
color : Theme.of(context).colorScheme.tertiary,
thickness: 2,
          ),

                    ListTile(
            leading: Icon(Icons.shop),
            title: Text('Boutique'),
            onTap: () {
              // Action à effectuer lors du clic sur "Paramètres"
              Navigator.restorablePushNamedAndRemoveUntil(context, "/page-boutique",
               (predicate) => false);
            },
          ),
          Divider(
color : Theme.of(context).colorScheme.tertiary,
thickness: 2,
          ),
          
        ],
      ),
    );
  }
}