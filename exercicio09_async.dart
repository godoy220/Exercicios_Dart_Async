import 'dart:async';

void main() {
  final controller = StreamController<int>.broadcast();

  controller.stream.listen((n) => print('Listener 1 (Imprime): $n'));

  int contador = 0;
  controller.stream.listen((n) {
    contador++;
    print('Listener 2 (Contador): Já recebi $contador números');
  });

  int soma = 0;
  controller.stream.listen((n) {
    soma += n;
    print('Listener 3 (Soma total): $soma');
  });

  for (int i = 1; i <= 10; i++) {
    controller.sink.add(i);
  }
  
  controller.close();
}