import 'package:apptest3/components/end_drawer_perso.dart';
import 'package:apptest3/services/api_services.dart';
import 'package:flutter/material.dart';

class PageAcceuil extends StatefulWidget { // Singleton pattern pour la page d'accueil permet d'avoir 
                                          //une seule instance de cette page dans l'application c'est à dire un seul et unique objet de cette page ce qui permet d'optimiser l'utilisation de la mémoire et les performances de l'application
  const PageAcceuil({super.key});

  @override
  State<PageAcceuil> createState() => _PageAcceuilState();
}

class _PageAcceuilState extends State<PageAcceuil> { // Statefulwidget car la page d'accueil peut évoluer en fonction des données récupérées depuis l'API REST
  List <Map<String, dynamic>>  data = [];
  bool _isLoading = false;

  @override
void initState() {
    super.initState();
  ApiServices apiServices = ApiServices(); // instance de la classe ApiServices pour appeler la méthode getData de cette classe 
    _isLoading = true; // indique que les données sont en cours de chargement pour afficher un indicateur de chargement qui peut etre personalisé
    apiServices.getData('https://jsonplaceholder.typicode.com/users').then((result) { // appel de la méthode getData qui retourne une liste de données de type dynamique
      setState(() { 
        
        _isLoading = false;
        data = List<Map<String, dynamic>>.from(result); // conversion du résultat en liste de map<String, dynamic>
      });
    });
  }

  @override


  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: EndDrawerPerso(), // Ajout du drawer personnalisé à la page d'accueil
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor, // Utilisation des couleurs définies dans le thème
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        title: Text('Page Accueil'),
      ),

      body : Center ( // Centre le contenu de la page
        child : Container(
          margin: const EdgeInsets.all(10),
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.primary,
              width: 3,
            ),
borderRadius: BorderRadius.all(Radius.circular(10)),
          ),

child: _isLoading
              ? CircularProgressIndicator()
              : ((data.isNotEmpty)
                    ? ListView.separated(
                        itemBuilder: (context, index) {
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundImage: NetworkImage(
                                "https://i.pravatar.cc/150?img=${data[index]["id"]}", // Utilisation de l'ID de l'utilisateur pour générer une image d'avatar unique
                              ),
                              radius: 60,
                            ),
                            title: Text(data[index]["name"]),
                            subtitle: Text(data[index]["email"]),
                          );
                        },
                        separatorBuilder: (context, index) {
                          return Divider(
                            color: Theme.of(context).colorScheme.tertiary,
                            thickness: 4,
                          );
                        },
                        itemCount: data.length,
                      )
                    : Text(
                        "Liste vide !",
                        style: Theme.of(context).textTheme.headlineMedium,
                      )), //Condition ? (valeur si vrai) : (v((si donnee non vide) ? (affichage) : (affiche texte aucune donnee) )),
        ),
        ),
      );  
   
  }
}

// pattern singleton pour la page d'accueil son objectif est d'avoir une seule instance de cette page dans l'application
// methode initstate permet d'initialiser les variables d'etat de la page , executer une seule fois lors de la creation de la page