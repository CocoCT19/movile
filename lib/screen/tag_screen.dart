import 'package:flutter/material.dart';
import '../services/api_services.dart';
import 'detail_screen.dart';

class TagScreen extends StatefulWidget {

  final String tag;

  const TagScreen({super.key, required this.tag});

  @override
  State<TagScreen> createState() => _TagScreenState();
}

class _TagScreenState extends State<TagScreen> {

  List recetas = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    cargar();
  }

  cargar() async {

    final data = await ApiServices.getRecipes();

    List todas = data['recipes'];

    recetas = todas.where((receta) {

      List tags = receta["tags"];

      return tags.contains(widget.tag);

    }).toList();

    setState(() {
      cargando = false;
    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("${widget.tag}"),
      ),

      body: cargando
          ? const Center(child: CircularProgressIndicator())
          : recetas.isEmpty
              ? const Center(
                  child: Text("No hay recetas con este tag"),
                )
              : ListView.builder(

                  itemCount: recetas.length,

                  itemBuilder: (context, index) {

                    final receta = recetas[index];

                    return Card(

                      margin: const EdgeInsets.all(10),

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
    );
  }
}