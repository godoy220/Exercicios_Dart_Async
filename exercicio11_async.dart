Map<String, String> cache = {'tema': 'escuro'};

Future<String?> buscarDaAPI(String chave) async {
  await Future.delayed(Duration(seconds: 2));
  return 'valor_da_api';
}

Future<String?> buscarConfiguracao(String chave) async {
  return cache[chave] ?? await buscarDaAPI(chave);
}

void main() async {
  print(await buscarConfiguracao('tema'));
  print(await buscarConfiguracao('idioma'));
}