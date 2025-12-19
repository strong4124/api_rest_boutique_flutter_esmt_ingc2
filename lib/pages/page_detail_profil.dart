import 'package:flutter/material.dart';

class PageDetailsProfil extends StatefulWidget {
  const PageDetailsProfil({super.key});

  @override
  State<PageDetailsProfil> createState() => _PageDetailsProfilState();
}

class _PageDetailsProfilState extends State<PageDetailsProfil> {
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    print("-" * 100);
    print("Arguments depuis la page d'acceuil");
    print(args);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back,
          ),
        ),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width,
          margin: EdgeInsets.symmetric(
            vertical: 10,
            horizontal: 10,
          ),
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.primary,
              width: 3,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: 100,
                width: 100,
                padding: EdgeInsets.all(8),
                margin: EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 10,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.primary,
                    width: 3,
                  ),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Hero(
                  tag: args["image"],
                  child: CircleAvatar(
                    backgroundImage: NetworkImage(args["image"]),
                    radius: 150,
                  ),
                ),
              ),
              Text(
                args["name"],
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(
                "Email de l'utilisateur",
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}