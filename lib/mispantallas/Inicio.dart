import 'package:flutter/material.dart';

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text('Dog Club - Shop'),
        backgroundColor: const Color(0xFF1976D2),
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 10),
          Icon(Icons.pets), // Paw icon
          SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Datos del alumno
              const Text("Nicolas Rios Perales 6I", 
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF0D47A1))),
              const SizedBox(height: 20),
              
              // Tabs de categorías
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  Text("Cachorros", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text("Adultos", style: TextStyle(color: Colors.grey)),
                  Text("Senior", style: TextStyle(color: Colors.grey)),
                ],
              ),
              const Divider(),
              const Text("Lo más buscado", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              
              // Fila de imágenes (Must haves)
              Row(
                children: [
                  Expanded(child: _buildImageCard("https://raw.githubusercontent.com/NicolasRios12/imagenes-para-flutter-6I-fecha-11-feb-2026/refs/heads/main/360_F_83328481_Zsc0X8PEmN7PQqbb6nFZp1gq1LghHaZh.webp", "Plan Verano")),
                  const SizedBox(width: 10),
                  Expanded(child: _buildImageCard("https://raw.githubusercontent.com/NicolasRios12/imagenes-para-flutter-6I-fecha-11-feb-2026/refs/heads/main/pexels-photo-1108099.webp", "Hot Sales")),
                ],
              ),
              const SizedBox(height: 20),
              
              // Listado de servicios
              _buildListCategory(context, "Guardería Diaria", "https://raw.githubusercontent.com/NicolasRios12/imagenes-para-flutter-6I-fecha-11-feb-2026/refs/heads/main/dogs-6463032_640.webp"),
              _buildListCategory(context, "Estética Canina", "https://raw.githubusercontent.com/NicolasRios12/imagenes-para-flutter-6I-fecha-11-feb-2026/refs/heads/main/perro2.png"),
              
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0D47A1)),
                  onPressed: () => Navigator.pushNamed(context, '/pantalla2'),
                  child: const Text("Ver Catálogo Completo", style: TextStyle(color: Colors.white)),
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFFBBDEFB),
        selectedItemColor: const Color(0xFF0D47A1),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Buscar'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favoritos'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Bolsa'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }

  Widget _buildImageCard(String url, String title) {
    return Column(
      children: [
        Container(
          height: 150,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            image: DecorationImage(image: NetworkImage(url), fit: BoxFit.cover),
          ),
        ),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildListCategory(BuildContext context, String title, String url) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: ListTile(
        leading: Image.network(url, width: 50, height: 50, fit: BoxFit.cover),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => Navigator.pushNamed(context, '/pantalla2'),
      ),
    );
  }
}