Future<String> buscarUsuario() async {
  await Future.delayed(Duration(seconds: 2));
   throw Exception('Erro de conexão ao buscar usuário.');
  return 'Maria Silva';
}

void main() async {
  print('Buscando usuário...');
  try {
    String resultado = await buscarUsuario();
    print('Usuário encontrado: $resultado');
  } catch (erro) {
    print('Algo deu errado: $erro');
  }
}