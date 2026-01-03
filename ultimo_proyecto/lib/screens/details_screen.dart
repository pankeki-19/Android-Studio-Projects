import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import '../models/item.dart';

class DetailsScreen extends StatefulWidget {
  final Item item;
  final int index; // Índice del elemento en la lista
  final Function(Item) onFavoriteToggled;

  DetailsScreen({required this.item, required this.index, required this.onFavoriteToggled});

  @override
  _DetailsScreenState createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  late ConfettiController _confettiController;
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();
    // Inicializamos el controlador de confetti
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));

    // Alterna entre confetti y animación nativa según el índice
    if (widget.index % 2 == 0) {
      _confettiController.play(); // Efecto confetti
    } else {
      Future.delayed(Duration(milliseconds: 200), () {
        setState(() {
          _opacity = 1.0; // Efecto de opacidad gradual
        });
      });
    }
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.item.name)),
      body: Stack(
        children: [
          // Confetti effect (solo para índices pares)
          if (widget.index % 2 == 0)
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirection: 3.14 / 2,
                emissionFrequency: 0.05,
                numberOfParticles: 30,
                gravity: 0.5,
              ),
            ),
          // Contenido de la pantalla
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: widget.index % 2 == 0
                ? _buildContent() // Sin opacidad (confetti)
                : AnimatedOpacity( // Efecto gradual para índices impares
              opacity: _opacity,
              duration: Duration(seconds: 1),
              child: _buildContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        Image.asset(widget.item.detailedImagePath),
        SizedBox(height: 16),
        Text(
          widget.item.name,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Text(widget.item.longDescription),
        SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {
            widget.onFavoriteToggled(widget.item);
            setState(() {}); // Actualizar estado
          },
          child: Text(widget.item.isFavorite ? 'Unmark Favorite' : 'Mark as Favorite'),
        ),
      ],
    );
  }
}