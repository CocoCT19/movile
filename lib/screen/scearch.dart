import 'package:flutter/material.dart';
import '../services/api_services.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() =>
      _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {

  final TextEditingController controller =
      TextEditingController();

  List resultados = [];

  bool ascendente = true;

  void ordenar() {

    resultados.sort((a, b) {

      if (ascendente) {
        return a['name'].compareTo(b['name']);
      } else {
        return b['name'].compareTo(a['name']);
      }

    });

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: TextField(

          controller: controller,

          decoration: const InputDecoration(
            hintText: "Buscar receta",
          ),

        ),

        actions: [

          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () async {

              resultados = await ApiServices
                  .searchRecipes(controller.text);

              setState(() {});
            },
          ),

          IconButton(

            icon: Icon(
              ascendente
                  ? Icons.arrow_upward
                  : Icons.arrow_downward,
            ),

            onPressed: () {

              ascendente = !ascendente;

              ordenar();

            },

          ),

        ],
      ),

      body: Column(

        children: [

          Padding(
            padding: const EdgeInsets.all(10),
            child: Text(
              "Resultados encontrados: ${resultados.length}",
              style: const TextStyle(fontSize: 16),
            ),
          ),

          Expanded(

            child: ListView.builder(

              itemCount: resultados.length,

              itemBuilder: (context, index) {

                final receta = resultados[index];

                return Card(

                  margin: const EdgeInsets.all(8),

                  child: ListTile(

                    leading: Image.network(
                      receta["image"],
                      width: 60,
                      fit: BoxFit.cover,
                    ),

                    title: Text(receta["name"]),

                    subtitle: Text(
                        "Cuisine: ${receta["cuisine"]}"),

                    onTap: () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              DetailScreen(
                                  detalles: receta),
                        ),
                      );

                    },

                  ),
                );
              },
            ),
          )

        ],
      ),
    );
  }
}