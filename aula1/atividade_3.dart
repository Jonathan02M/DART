void main() {
  String numeroString = "42";

  int numeroInt = int.parse(numeroString);
  double numeroDouble = double.parse(numeroString);

  int valor = 100;
  String valorString = valor.toString();

  print("String original: $numeroString (${numeroString.runtimeType})");
  print("Convertido para int: $numeroInt (${numeroInt.runtimeType})");
  print("Convertido para double: $numeroDouble (${numeroDouble.runtimeType})");

  print("Int original: $valor (${valor.runtimeType})");
  print("Convertido para String: $valorString (${valorString.runtimeType})");
}