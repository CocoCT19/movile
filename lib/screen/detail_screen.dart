import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {

  final Map detalles;

  const DetailScreen({super.key, required this.detalles});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(detalles["name"]),
      ),

      body: SingleChildScrollView(

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Image.network(
              detalles["image"],
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(16),

              child: Text(
                detalles["name"],
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16),

              child: Row(
                children: [

                  const Icon(Icons.star,
                      color: Colors.amber),

                  Text(" ${detalles["rating"]}"),

                  const SizedBox(width: 20),

                  const Icon(Icons.timer),

                  Text(
                      " ${detalles["prepTimeMinutes"]} min"),

                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Ingredientes",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            ...detalles["ingredients"].map<Widget>((i) {

              return ListTile(
                leading: const Icon(Icons.check),
                title: Text(i),
              );

            }).toList(),

            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Instrucciones",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            ...detalles["instructions"].map<Widget>((i) {

              return ListTile(
                leading:
                    const Icon(Icons.restaurant_menu),
                title: Text(i),
              );

            }).toList(),

            const SizedBox(height: 20)

          ],
        ),
      ),
    );
  }
}