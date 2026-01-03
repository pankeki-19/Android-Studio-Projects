import 'package:flutter/material.dart';
import '../models/place.dart';
import 'detail_screen.dart';
import '../widgets/contact_form.dart';

final List<Place> places = [
  Place(
    name: "Banff National Park",
    shortDescription: "Montañas y glaciares.",
    longDescription:
    "Un lugar icónico con glaciares, lagos turquesas y montañas, ideal para actividades al aire libre.",
    imageUrl: "assets/images/banff_thumb.jpg",
    detailImageUrl: "assets/images/banff_detail.jpg",
  ),
  // Más lugares...
];

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Set<int> favorites = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Naturaleza en Alberta")),
      body: ListView.builder(
        itemCount: places.length + 1,
        itemBuilder: (context, index) {
          if (index == places.length) return _buildContactForm();
          return ListTile(
            leading: Image.asset(places[index].imageUrl, width: 50, height: 50),
            title: Text(places[index].name),
            subtitle: Text(places[index].shortDescription),
            trailing: Icon(
              favorites.contains(index) ? Icons.favorite : Icons.favorite_border,
              color: favorites.contains(index) ? Colors.red : null,
            ),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  place: places[index],
                  isFavorite: favorites.contains(index),
                  onFavoriteToggle: () {
                    setState(() {
                      if (favorites.contains(index)) {
                        favorites.remove(index);
                      } else {
                        favorites.add(index);
                      }
                    });
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContactForm() {
    return ListTile(
      title: ElevatedButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => ContactForm(),
          );
        },
        child: Text("Agregar Información de Contacto"),
      ),
    );
  }
}