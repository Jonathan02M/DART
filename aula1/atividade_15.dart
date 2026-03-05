mixin Voador {
  void voar() => print("Voando...");
}

mixin Nadador {
  void nadar() => print("Nadando...");
}

mixin Corredor {
  void correr() => print("Correndo...");
}

class Pato with Nadador, Voador {}

class Golfinho with Nadador {}

class Avestruz with Corredor {}

void main() {
  var pato = Pato();
  var golfinho = Golfinho();
  var avestruz = Avestruz();

  pato.voar();
  pato.nadar();

  golfinho.nadar();

  avestruz.correr();
}