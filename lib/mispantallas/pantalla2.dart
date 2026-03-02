import 'package:flutter/material.dart';

class Pantalla2 extends StatelessWidget {
  const Pantalla2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text('Planes Disponibles'),
        backgroundColor: const Color(0xFFBBDEFB), // Color diferente según instrucción
        foregroundColor: Colors.black,
        actions: const [
          Icon(Icons.filter_list),
          SizedBox(width: 15),
          Icon(Icons.search),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Filtros", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("Ordenar por", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(16),
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              childAspectRatio: 0.7,
              children: [
                _buildGridItem(context, "Plan Básico", "\$120", "https://raw.githubusercontent.com/NicolasRios12/imagenes-para-flutter-6I-fecha-11-feb-2026/refs/heads/main/dogs-6463032_640.webp"),
                _buildGridItem(context, "Plan VIP", "\$250", "https://raw.githubusercontent.com/NicolasRios12/imagenes-para-flutter-6I-fecha-11-feb-2026/refs/heads/main/border-collie-inteligente_25a6932c_260112115754_800x800.webp"),
                _buildGridItem(context, "Baño Spa", "\$80", "https://raw.githubusercontent.com/NicolasRios12/imagenes-para-flutter-6I-fecha-11-feb-2026/refs/heads/main/perro2.png"),
                _buildGridItem(context, "Entrenamiento", "\$300", "https://raw.githubusercontent.com/NicolasRios12/imagenes-para-flutter-6I-fecha-11-feb-2026/refs/heads/main/pexels-photo-1108099.webp"),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildGridItem(BuildContext context, String title, String price, String url) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/pantalla3'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                image: DecorationImage(image: NetworkImage(url), fit: BoxFit.cover),
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(price, style: const TextStyle(color: Color(0xFF0D47A1))),
        ],
      ),
    );
  }
}