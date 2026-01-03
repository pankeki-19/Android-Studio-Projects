import 'package:flutter/material.dart';

class GatoScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalles del Gato'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://w7.pngwing.com/pngs/463/199/png-transparent-cat-kitty-creative-cat-cat-thumbnail.png', // Reemplaza con la URL de una imagen de un gato
              width: 200,
              height: 200,
            ),
            SizedBox(height: 20),
            Text(
              'Este es un gato. Los gatos son animales curiosos y ágiles.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
