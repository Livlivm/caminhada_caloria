import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../models/caminhada.dart';

class ArquivoService {
  static const String nomeArquivo = 'caminhadas.csv';

  // Local onde o arquivo será salvo
  Future<File> _obterArquivo() async {
    final diretorio = await getApplicationDocumentsDirectory();

    return File('${diretorio.path}/$nomeArquivo');
  }

  // Salvar todas as caminhadas
  Future<void> salvarCaminhadas(List<Caminhada> caminhadas) async {
    final arquivo = await _obterArquivo();

    final conteudo = caminhadas
        .map((caminhada) {
          return caminhada.toCsv();
        })
        .join('\n');

    await arquivo.writeAsString(conteudo);
  }

  // Carregar caminhadas
  Future<List<Caminhada>> carregarCaminhadas() async {
    final arquivo = await _obterArquivo();

    if (!await arquivo.exists()) {
      return [];
    }

    final conteudo = await arquivo.readAsString();

    if (conteudo.trim().isEmpty) {
      return [];
    }

    final linhas = conteudo.split('\n');

    return linhas
        .where((linha) => linha.trim().isNotEmpty)
        .map((linha) => Caminhada.fromCsv(linha))
        .toList();
  }
}
