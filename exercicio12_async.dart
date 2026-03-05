import 'dart:async';

Future<String?> autenticarUsuario() async {
  await Future.delayed(Duration(seconds: 1));
  return 'User123';
}

Future<String> buscarVendas() async {
  await Future.delayed(Duration(seconds: 2)); return '150 vendas';
}
Future<String> buscarVisitas() async {
  await Future.delayed(Duration(seconds: 2)); return '3000 visitas';
}

Stream<String> notificacoesStream() async* {
  yield 'Sistema online';
  await Future.delayed(Duration(seconds: 3));
  yield 'Nova venda realizada!';
}

void main() async {
  try {
    print('Iniciando Dashboard...');
    
    final usuario = await autenticarUsuario();
    if (usuario == null) throw Exception('Falha na autenticação');
    print('Bem-vindo, $usuario!');

    notificacoesStream().listen((notificacao) {
      print('Notificação: $notificacao');
    });

    print('Carregando métricas...');
    final metricas = await Future.wait([buscarVendas(), buscarVisitas()]);
    print('Dashboard carregado: Vendas: ${metricas[0]} | Visitas: ${metricas[1]}');

  } catch (e) {
    print('Erro no Dashboard: $e');
  }
}