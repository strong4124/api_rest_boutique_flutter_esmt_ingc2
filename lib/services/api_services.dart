import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiServices {
  static final ApiServices _singleton = ApiServices._internal();
  ApiServices._internal(); // constructeur privé qui ne peut être appelé que dans cette classe
  factory ApiServices() {
    return _singleton;
  }

// creer des methodes pour les appels API ici
Future<dynamic> getData(String url) async { // methode asynchrone pour recuperer des donnees depuis une API
    // logique pour appeler une API et recuperer des donnees
   // print('Appel API pour recuperer des donnees');
try {
      
      final response = await http.get(Uri.parse(url)); // appel de l'API en utilisant la methode get de la librairie http
      if (response.statusCode == 200) { // si le code de reponse est 200, cela signifie que l'appel a reussi on retourne les donnees
        return jsonDecode(response.body);
    } else { // sinon on lance une exception avec le code de reponse
        throw Exception('Erreur de chargement : ${response.statusCode} . Raison : ${response.reasonPhrase} ');
      }
    }
    
    catch (e ,stackTrace) { // capture des erreurs et affichage dans la console
      print("$e, ---------- $stackTrace");

      
    }
  }

}