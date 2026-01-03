import 'package:flutter/material.dart';
import '../models/place.dart';

class DetailScreen extends StatelessWidget {
  final Place place;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;

  DetailScreen({
    required this.place,
    required this.isFavorite,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(place.name)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Hero(
            tag: place.name,
            child: Image.asset(place.detailImageUrl, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(place.name, style: TextStyle(fontSize: 24)),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(place.longDescription),
          ),
          Center(
            child: ElevatedButton.icon(
              onPressed: onFavoriteToggle,
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
              ),
              label: Text(
                isFavorite ? "Quitar de Favoritos" : "Marcar como Favorito",
              ),
            ),
          ),
        ],
      ),
    );
  }
}