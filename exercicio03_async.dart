Future<String> autenticar() async {
  await Future.delayed(Duration(seconds: 1));
  return 'token_123';
}

Future<Map<String, dynamic>> buscarPerfil(String token) async {
  await Future.delayed(Duration(seconds: 1));
  return {'id': 1, 'nome': 'Carlos'};
}

Future<List<String>> buscarPedidos(int id) async {
  await Future.delayed(Duration(seconds: 1));
  return ['Pedido A', 'Pedido B'];
}

void main() async {
  print('Iniciando sistema...');
  final token = await autenticar();
  final perfil = await buscarPerfil(token);
  final pedidos = await buscarPedidos(perfil['id']);
  
  print('Pedidos do ${perfil['nome']}: $pedidos');
}