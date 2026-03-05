import 'dart:async';

Stream<String> simularCliques() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(Duration(milliseconds: 500));
    yield 'Clique $i';
  }
}

void main() {
  Timer? debounceTimer;

  simularCliques().listen((evento) {
    print('Evento recebido: $evento');
    
    debounceTimer?.cancel();
    
    debounceTimer = Timer(Duration(seconds: 1), () {
      print('Processado após inatividade: $evento');
    });
  });
}