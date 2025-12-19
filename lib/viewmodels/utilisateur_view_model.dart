import 'package:apptest3/models/utilisateur_model.dart';
import 'package:apptest3/services/api_services.dart';

class UtilisateurViewModel {
 final ApiServices  api;

 UtilisateurViewModel(this.api);

 List<UtilisateurModel> utilisateurs = [];

bool isLoading = false;
String? error ;

Future <void> chargerUtilisateur() async{
  isLoading = true;
  error = null;
  try{
 final result = await api.getData(
  "https://jsonplaceholder.typicode.com/users",
 );
 final List <Map <String,dynamic>> utilisateursEnListMapString =
List <Map <String,dynamic>>.from(result);

// 
//
utilisateurs = utilisateursEnListMapString.map((value){
  return UtilisateurModel.fromMap(value);
}).toList();
// avec la boucle for in

for(var userEncours in utilisateursEnListMapString){
  utilisateurs.add(UtilisateurModel.fromMap(userEncours));
}



  }catch(e){
    error = e.toString();

  }finally{
    isLoading = false;
  }
}

}