double calcularArea(double largura, double altura) {
  return largura * altura;
}

double calcularAreaArrow(double l, double h) => l * h;

void main() {
  print("Área tradicional: ${calcularArea(5, 10)}");
  print("Área arrow: ${calcularAreaArrow(5, 10)}");
}