class Caminhada {
  String partida;
  String chegada;
  double distanciaEmKm;
  double pesoAtualKg;

  Caminhada({
    required this.partida,
    required this.chegada,
    required this.distanciaEmKm,
    required this.pesoAtualKg,
  });

  // Cálculo das calorias
  double get calorias {
    return 0.7 * pesoAtualKg * distanciaEmKm;
  }

  // Transforma o objeto em uma linha CSV
  String toCsv() {
    return '$partida;$chegada;$distanciaEmKm;$pesoAtualKg';
  }

  // Cria uma caminhada a partir de uma linha CSV
  factory Caminhada.fromCsv(String linha) {
    final dados = linha.split(';');

    return Caminhada(
      partida: dados[0],
      chegada: dados[1],
      distanciaEmKm: double.parse(dados[2]),
      pesoAtualKg: double.parse(dados[3]),
    );
  }
}
