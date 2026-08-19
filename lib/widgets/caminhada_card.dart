import 'package:flutter/material.dart';

import '../models/caminhada.dart';

class CaminhadaCard extends StatelessWidget {
  final Caminhada caminhada;
  final VoidCallback onExcluir;
  final VoidCallback onEditar;

  const CaminhadaCard({
    super.key,
    required this.caminhada,
    required this.onExcluir,
    required this.onEditar,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: onEditar,

        leading: const CircleAvatar(child: Icon(Icons.directions_walk)),

        title: Text(
          '${caminhada.partida} → ${caminhada.chegada}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 5),

            Text('${caminhada.distanciaEmKm.toStringAsFixed(1)} km'),

            Text('Peso: ${caminhada.pesoAtualKg.toStringAsFixed(1)} kg'),

            Text('Calorias: ${caminhada.calorias.toStringAsFixed(1)} kcal'),
          ],
        ),

        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          onPressed: onExcluir,
        ),
      ),
    );
  }
}
