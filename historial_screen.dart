import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HistorialScreen extends StatelessWidget {
  const HistorialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Últimas 10 Partidas")),
      body: StreamBuilder<QuerySnapshot>(
        // CONSULTA: Filtrar por finalizadas, ordenar por fecha y limitar a 10
        stream: FirebaseFirestore.instance
            .collection('Partidas')
            .where('status', isEqualTo: 'finalizada')
            .orderBy('finished_at', descending: true)
            .limit(10)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          
          var partidas = snapshot.data!.docs;

          return ListView.builder(
            itemCount: partidas.length,
            itemBuilder: (context, index) {
              var p = partidas[index];
              return ListTile(
                title: Text("${p['player1_nickname']} vs ${p['player2_nickname']}"),
                subtitle: Text("Ganador: ${p['winner_name']}"),
                trailing: const Icon(Icons.history),
                onTap: () {
                  // Aquí mostraremos el listado de movimientos
                  _mostrarMovimientos(context, p['moves']);
                },
              );
            },
          );
        },
      ),
    );
  }

  void _mostrarMovimientos(BuildContext context, List moves) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Movimientos de la partida"),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: moves.length,
            itemBuilder: (context, i) => Text("Turno ${i+1}: ${moves[i]['u']} en casilla ${moves[i]['p']}"),
          ),
        ),
      ),
    );
  }
}