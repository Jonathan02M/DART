double executarOperacao(double a, double b, Function operacao) {
  return operacao(a, b);
}

double soma(double a, double b) => a + b;
double sub(double a, double b) => a - b;
double mult(double a, double b) => a * b;
double div(double a, double b) => a / b;

void main() {
  print(executarOperacao(10, 5, soma));
  print(executarOperacao(10, 5, sub));
  print(executarOperacao(10, 5, mult));
  print(executarOperacao(10, 5, div));

} 