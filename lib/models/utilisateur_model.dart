class UtilisateurModel{
  final String name;
   final String username;
    final String email;
     final int id;
     final Map<String,dynamic> address;

UtilisateurModel({
  required this.name,
  required this.username,
  required this.email,
  required this.address,
  required this.id,
});
factory UtilisateurModel.fromMap(Map<String,dynamic> json){
  return UtilisateurModel(
    name: json['name'],
    username: json['username'],
    email: json['email'],
    address: json['address'],
    id: json['id'],
  );




}
}