import 'package:flutter/material.dart';

class Pantalla3 extends StatelessWidget {
  const Pantalla3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text('Detalles del Servicio'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        // AGREGAMOS EL BOTÓN PERSONALIZADO PARA VOLVER AL INICIO
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Esto cierra las pantallas hasta llegar a la ruta raíz '/' (Inicio)
            Navigator.popUntil(context, ModalRoute.withName('/'));
          },
        ),
        actions: const [
          Icon(Icons.share),
          SizedBox(width: 15),
          Icon(Icons.more_vert),
          SizedBox(width: 10),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagen Principal subida desde URL
            Container(
              height: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                image: const DecorationImage(
                  image: NetworkImage("https://images.unsplash.com/photo-1548199973-03cce0bbc87b?q=80&w=500"),
                  fit: BoxFit.cover
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Plan Premium\nDog Club", 
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Text("\$250", 
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0D47A1))),
              ],
            ),
            const SizedBox(height: 15),
            const Text(
              "Incluye estancia completa de 8 horas, socialización supervisada, "
              "alimentación premium y un reporte fotográfico de las actividades de tu mascota.",
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 10),
            const Text("Tamaño del perro:", style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              children: [
                _buildCircleOption(Colors.brown),
                _buildCircleOption(Colors.white),
                _buildCircleOption(Colors.black),
                _buildCircleOption(Colors.orange),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0D47A1), // Color solicitado
                      padding: const EdgeInsets.symmetric(vertical: 15)
                    ),
                    onPressed: () {
                      // Acción opcional de reserva
                    },
                    child: const Text("RESERVAR AHORA", style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(5)
                  ),
                  child: const Icon(Icons.favorite_border),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCircleOption(Color color) {
    return Container(
      margin: const EdgeInsets.only(right: 10, top: 10),
      width: 30,
      height: 10,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey),
      ),
    );
  }
}