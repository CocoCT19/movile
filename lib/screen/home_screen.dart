import 'package:flutter/material.dart';
import 'package:practica_examen_final/screen/scearch.dart';
import '../services/api_services.dart';
import 'detail_screen.dart';
import 'tag_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List recetas = [];
  List filtradas = [];

  void filtrarTag(String tag) {
    filtradas = recetas.where((r) => r["tags"].contains(tag)).toList();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Recipe App"),

        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchScreen()),
              );
            },
          ),
        ],
      ),

      body: FutureBuilder<Map<String, dynamic>>(
        future: ApiServices.getRecipes(),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Error cargando recetas"));
          }

          recetas = snapshot.data!['recipes'];

          final mostrar = filtradas.isEmpty ? recetas : filtradas;

          return ListView.builder(
            padding: const EdgeInsets.all(10),

            itemCount: mostrar.length,

            itemBuilder: (context, index) {
              final receta = mostrar[index];

              return Card(
                elevation: 5,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),

                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(detalles: receta),
                      ),
                    );
                  },

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(15),
                        ),

                        child: Image.network(
                          receta["image"],
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(10),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              receta["name"],
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text("Cuisine: ${receta["cuisine"]}"),

                            Text("Difficulty: ${receta["difficulty"]}"),

                            Text("Prep: ${receta["prepTimeMinutes"]} min"),

                            Row(
                              children: [
                                const Icon(Icons.star, color: Colors.amber),

                                Text("${receta["rating"]}"),
                              ],
                            ),

                            const SizedBox(height: 8),

                            Wrap(
                              spacing: 6,

                              children: receta["tags"].map<Widget>((tag) {
                                return ActionChip(
                                  label: Text(tag),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            TagScreen(tag: tag),
                                      ),
                                    );
                                  },
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
