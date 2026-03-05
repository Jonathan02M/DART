class Produto {
  String nome;
  double preco;
  int estoque;

  Produto(this.nome, this.preco, this.estoque);

  void exibirInfo() {
    print("Produto: $nome | Preço: $preco | Estoque: $estoque");
  }
}

void main() {
  var p1 = Produto("Mouse", 50, 10);
  var p2 = Produto("Teclado", 120, 5);
  var p3 = Produto("Monitor", 900, 3);

  p1.exibirInfo();
  p2.exibirInfo();
  p3.exibirInfo();
}