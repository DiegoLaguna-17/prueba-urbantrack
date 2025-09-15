import 'package:flutter/material.dart';

class EncuestaCard extends StatelessWidget {
  final String titulo;
  final String descripcion;
  final VoidCallback? onTap;
  final VoidCallback? onButtonPressed; // acción del botón


  const EncuestaCard({
    super.key,
    required this.titulo,
    required this.descripcion,
    this.onTap,
    this.onButtonPressed
  });

  @override
Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: ListTile(
        leading: Icon(Icons.star_border, color:Color.fromARGB(255, 10, 128, 251)),
        title: Text(titulo, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        subtitle: Text(descripcion),
        onTap: onTap,
       trailing: ElevatedButton(
          onPressed: onButtonPressed ?? () {}, // asegura que NO sea null
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.fromARGB(255, 95,255,18), // fondo azul
            foregroundColor: Colors.white,                             // texto blanco
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child:Text("Resumen",style: TextStyle(color: Colors.black),),
        ),
      ),
    );
  }
}
