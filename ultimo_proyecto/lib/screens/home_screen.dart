import 'package:flutter/material.dart';
import '../models/item.dart';
import 'details_screen.dart';
import 'contact_form_screen.dart'; // Importa la nueva pantalla del formulario

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Item> items = [
    Item(
      name: 'El Lobo Alfa Siempre Encuentra el Camino',
      shortDescription: 'No sigo caminos, los creo.',
      longDescription: 'No sigue caminos, los crea. Su instinto y determinación lo llevan siempre hacia la cima.',
      imagePath: 'assets/images/item1.png',
      detailedImagePath: 'assets/images/item1_detail.png',
    ),
    Item(
      name: 'El Silencio del Alfa',
      shortDescription: 'Hablar es fácil, liderar es un arte.',
      longDescription: 'El alfa no necesita hablar fuerte. Su presencia y acciones dicen más que las palabras.',
      imagePath: 'assets/images/item2.png',
      detailedImagePath: 'assets/images/item2_detail.png',
    ),
    Item(
      name: 'Solitario Pero Nunca Débil',
      shortDescription: 'La manada me sigue, pero mi camino es mío.',
      longDescription: 'Camina solo, pero su fortaleza interna lo guía. No necesita compañía para demostrar su grandeza.',
      imagePath: 'assets/images/item3.png',
      detailedImagePath: 'assets/images/item3_detail.png',
    ),
    Item(
      name: 'La Fuerza Está en la Mente',
      shortDescription: 'No se trata de músculo, se trata de enfoque.',
      longDescription: 'La verdadera fuerza no está en los músculos, sino en la claridad y el enfoque de la mente.',
      imagePath: 'assets/images/item4.png',
      detailedImagePath: 'assets/images/item4_detail.png',
    ),
    Item(
      name: 'El Alfa No Grita, Lidera',
      shortDescription: 'Cuando hablo, el silencio reina.',
      longDescription: 'El respeto no se exige, se gana. Su liderazgo inspira sin necesidad de levantar la voz.',
      imagePath: 'assets/images/item5.png',
      detailedImagePath: 'assets/images/item5_detail.png',
    ),
    Item(
      name: 'El Camino del Lobo Alfa',
      shortDescription: 'Luchar, caer, levantarse. Esa es la ruta.',
      longDescription: 'Cada caída es una lección. El alfa lucha, aprende y sigue adelante con más fuerza.',
      imagePath: 'assets/images/item6.png',
      detailedImagePath: 'assets/images/item6_detail.png',
    ),
    Item(
      name: 'Sin Excusas, Solo Resultados',
      shortDescription: 'Cada marca es una historia de victoria.',
      longDescription: 'No busca pretextos. Cada cicatriz es una prueba de esfuerzo y logros reales.',
      imagePath: 'assets/images/item7.png',
      detailedImagePath: 'assets/images/item7_detail.png',
    ),
    Item(
      name: 'El Alfa Aprende del Fracaso',
      shortDescription: 'El dolor enseña más que el éxito."',
      longDescription: 'Fracasar no lo detiene, lo fortalece. Cada error es un paso hacia su grandeza.',
      imagePath: 'assets/images/item8.png',
      detailedImagePath: 'assets/images/item8_detail.png',
    ),
    Item(
      name: 'Liderazgo Nace en la Soledad',
      shortDescription: 'El líder no busca seguidores, ellos llegan solos.',
      longDescription: 'El alfa lidera porque aprendió a caminar solo. La verdadera fuerza está en ser autosuficiente.',
      imagePath: 'assets/images/item9.png',
      detailedImagePath: 'assets/images/item9_detail.png',
    ),
    Item(
      name: 'El Alfa No Compite, Inspira',
      shortDescription: 'No corro tras la cima, soy la cima.',
      longDescription: 'No busca superar a otros; inspira a los demás a ser mejores consigo mismos.',
      imagePath: 'assets/images/item10.png',
      detailedImagePath: 'assets/images/item10_detail.png',
    )
  ];

  void toggleFavorite(Item item) {
    setState(() {
      item.isFavorite = !item.isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lobos AUUUU!!!')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: Image.asset(items[index].imagePath),
                    title: Text(items[index].name),
                    subtitle: Text(items[index].shortDescription),
                    trailing: IconButton(
                      icon: Icon(
                        items[index].isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: items[index].isFavorite ? Colors.red : Colors.grey,
                      ),
                      onPressed: () {
                        toggleFavorite(items[index]);
                      },
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailsScreen(
                            item: items[index],
                            index: index, // Pasar el índice para alternar las animaciones
                            onFavoriteToggled: toggleFavorite,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
          // Botón para ir al formulario de contacto
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ContactFormScreen()),
                );
              },
              child: Text('Open Contact Form'),
            ),
          ),
        ],
      ),
    );
  }
}