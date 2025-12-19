import 'dart:convert';

//import 'package:app_api_rest_boutique/services/api_services.dart';
//import 'package:app_api_rest_boutique/viewmodels/utilisateur_view_model.dart';
import 'package:apptest3/services/api_services.dart';
import 'package:apptest3/viewmodels/utilisateur_view_model.dart';
import 'package:flutter/material.dart';

class PageAcceuil extends StatefulWidget {
  const PageAcceuil({super.key});

  @override
  State<PageAcceuil> createState() => _PageAcceuilState();
}

class _PageAcceuilState extends State<PageAcceuil> {
  UtilisateurViewModel _viewModel = new UtilisateurViewModel(ApiServices());

  @override
  void initState() {
    super.initState();
    ApiServices apiServices = ApiServices();
  }

  @override
  Widget build(BuildContext context) {
    Future<void> chargerUtilisateurs() async {
      await _viewModel.chargerUtilisateur();
      setState(() {});
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        title: const Text("Page Acceuil"),
      ),
      body: Center(
        child: _viewModel.isLoading
            ? CircularProgressIndicator()
            : Container(
                margin: const EdgeInsets.all(10),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.primary,
                    width: 3,
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                ),
                child: ((_viewModel.utilisateurs.isNotEmpty)
                    ? ListView.separated(
                        itemBuilder: (context, index) {
                          return ListTile(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                "/page-details-profil",
                                arguments: {
                                  "id": _viewModel.utilisateurs[index].id,
                                  "name": _viewModel.utilisateurs[index].name,
                                  "email": _viewModel.utilisateurs[index].email,
                                  "image":
                                      "https://i.pravatar.cc/150?img=${_viewModel.utilisateurs[index].id}",
                                },
                              );
                            },
                            leading: Hero(
                              tag: _viewModel.utilisateurs[index].id,
                              child: CircleAvatar(
                                backgroundImage: NetworkImage(
                                  "https://i.pravatar.cc/150?img=${_viewModel.utilisateurs[index].id}",
                                ),
                                radius: 60,
                              ),
                            ),
                            title: Text(_viewModel.utilisateurs[index].name),
                            subtitle: Text(_viewModel.utilisateurs[index].email),
                          );
                        },
                        separatorBuilder: (context, index) {
                          return Divider(
                            color: Theme.of(context).colorScheme.tertiary,
                            thickness: 4,
                          );
                        },
                        itemCount: _viewModel.utilisateurs.length,
                      )
                    : Text(
                        "Liste vide !",
                        style: Theme.of(context).textTheme.headlineMedium,
                      )),
              ),
      ),
    );
  }
}