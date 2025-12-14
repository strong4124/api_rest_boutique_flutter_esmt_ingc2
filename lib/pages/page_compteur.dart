import 'package:apptest3/components/end_drawer_perso.dart';
import 'package:flutter/material.dart';


class PageCompteur extends StatefulWidget {
  const PageCompteur({super.key});

  @override
  State<PageCompteur> createState() => _PageCompteurState();
}

 class _PageCompteurState extends State <PageCompteur> {
int _compteur = 0;
  
  @override
  Widget build (BuildContext context){
    print ("Rebuild");
    
    return Scaffold(
      endDrawer: EndDrawerPerso(),
      appBar: AppBar(
       backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
       foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        title: Text("Page Compteur"),
      ),

      body: Center(
        child : SafeArea(
          bottom: true,
          top: true,

          child: Container(
            margin: EdgeInsets.all (10),
            width: MediaQuery.of( context).size.width , // permet de recuperer la largeur de l'ecran
            decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
             border: Border.all(
              color: Theme.of(context).colorScheme.onPrimary,
              width: 3,
            ),
            //borderRadius: BorderRadius.circular(10),
            borderRadius: BorderRadius.all(Radius.circular(10)),
            ),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Valeur du Compteur :',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  '$_compteur',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text("cliquez sur le bouton pour incrementer le compteur",
                style: Theme.of(context).textTheme.bodySmall,
                ),
              ],


            ),
        ),),
        ),

      floatingActionButton: FloatingActionButton(
        onPressed: (){

         print( "La valeur du compteur avant incremention est : $_compteur");
          setState(() {
            _compteur++;
          });
        },
        child: Icon (Icons.add),
        
    ),
       
    );
      
    
    
    
  }
 }

 // lorsque l'on utilise un stateless widget, on ne peut pas modifier l'etat de l'interface utilisateur
 // pour modifier l'etat de l'interface utilisateur, il faut reconstruire la page en utilisant stateful widget
 // pour cela, on utilise un stateful widget fait la gestion des etats internes 
 // stateful widget est compose de deux classes : la classe qui herite de stateful widget et la classe qui herite de state
 // la classe qui herite de stateful widget est responsable de la creation de l'instance de la classe qui herite de state
 // pour reconstruire l'interface utilisateur, on utilise la methode setState() dans la classe qui herite de state
 // elle prend en parametre une fonction callback qui contient le code pour modifier l'etat interne