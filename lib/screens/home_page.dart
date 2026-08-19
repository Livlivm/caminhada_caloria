import 'package:flutter/material.dart';

import '../models/caminhada.dart';
import '../services/arquivo_service.dart';
import '../widgets/caminhada_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ArquivoService arquivoService = ArquivoService();

  List<Caminhada> caminhadas = [];

  @override
  void initState() {
    super.initState();
    carregarDados();
  }

  // Carrega os dados do arquivo
  Future<void> carregarDados() async {
    final dados = await arquivoService.carregarCaminhadas();

    setState(() {
      caminhadas = dados;
    });
  }

  // Salva os dados
  Future<void> salvarDados() async {
    await arquivoService.salvarCaminhadas(caminhadas);
  }

  // Adicionar caminhada
  void adicionarCaminhada() {
    mostrarFormulario();
  }

  // Excluir caminhada
  Future<void> excluirCaminhada(int index) async {
    setState(() {
      caminhadas.removeAt(index);
    });

    await salvarDados();
  }

  // Formulário para adicionar/editar
  void mostrarFormulario({Caminhada? caminhada, int? index}) {
    final partidaController = TextEditingController(
      text: caminhada?.partida ?? '',
    );

    final chegadaController = TextEditingController(
      text: caminhada?.chegada ?? '',
    );

    final distanciaController = TextEditingController(
      text: caminhada?.distanciaEmKm.toString() ?? '',
    );

    final pesoController = TextEditingController(
      text: caminhada?.pesoAtualKg.toString() ?? '',
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            caminhada == null ? 'Nova caminhada' : 'Editar caminhada',
          ),

          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: partidaController,
                  decoration: const InputDecoration(
                    labelText: 'Partida',
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: chegadaController,
                  decoration: const InputDecoration(
                    labelText: 'Chegada',
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: distanciaController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Distância (km)',
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: pesoController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Peso atual (kg)',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancelar'),
            ),

            ElevatedButton(
              onPressed: () async {
                final partida = partidaController.text.trim();
                final chegada = chegadaController.text.trim();

                final distancia = double.tryParse(
                  distanciaController.text.replaceAll(',', '.'),
                );

                final peso = double.tryParse(
                  pesoController.text.replaceAll(',', '.'),
                );

                if (partida.isEmpty ||
                    chegada.isEmpty ||
                    distancia == null ||
                    peso == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Preencha todos os campos corretamente.'),
                    ),
                  );

                  return;
                }

                final novaCaminhada = Caminhada(
                  partida: partida,
                  chegada: chegada,
                  distanciaEmKm: distancia,
                  pesoAtualKg: peso,
                );

                setState(() {
                  if (index != null) {
                    caminhadas[index] = novaCaminhada;
                  } else {
                    caminhadas.add(novaCaminhada);
                  }
                });

                await salvarDados();

                if (context.mounted) {
                  Navigator.pop(context);
                }
              },
              child: Text(caminhada == null ? 'Adicionar' : 'Salvar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Text(
          'Caminhadas',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: adicionarCaminhada,
          ),
        ],
      ),

      body: caminhadas.isEmpty
          ? const Center(
              child: Text(
                'Nenhuma caminhada cadastrada.',
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: caminhadas.length,

              itemBuilder: (context, index) {
                final caminhada = caminhadas[index];

                return CaminhadaCard(
                  caminhada: caminhada,

                  onExcluir: () {
                    excluirCaminhada(index);
                  },

                  onEditar: () {
                    mostrarFormulario(caminhada: caminhada, index: index);
                  },
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: adicionarCaminhada,
        child: const Icon(Icons.add),
      ),
    );
  }
}
