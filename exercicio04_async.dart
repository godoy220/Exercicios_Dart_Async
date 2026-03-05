Future<String> buscarProdutos() async {
  await Future.delayed(Duration(seconds: 2)); return 'Produtos';
}
Future<String> buscarCategorias() async {
  await Future.delayed(Duration(seconds: 2)); return 'Categorias';
}
Future<String> buscarPromocoes() async {
  await Future.delayed(Duration(seconds: 2)); return 'Promoções';
}
Future<String> buscarDestaques() async {
  await Future.delayed(Duration(seconds: 2)); return 'Destaques';
}

void main() async {
  print('Buscando dados...');
  final inicio = DateTime.now();

  final resultados = await Future.wait([
    buscarProdutos(), buscarCategorias(), buscarPromocoes(), buscarDestaques()
  ]);

  final fim = DateTime.now();
  final tempoTotal = fim.difference(inicio).inSeconds;

  print('Resultados: $resultados');
  print('Tempo total: $tempoTotal segundos');
}