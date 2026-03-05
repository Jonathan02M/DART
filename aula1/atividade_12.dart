class Produto {
  String nome;
  double preco;
  int estoque;

  Produto(this.nome, this.preco, this.estoque);

  Produto.semEstoque(this.nome, this.preco) : estoque = 0;

  Produto.promocao(String nome, double preco, int estoque)
      : nome = nome,
        preco = preco * 0.8,
        estoque = estoque;

  void exibirInfo() {
    print("$nome | $preco | $estoque");
  }
}

void main() {
  var p1 = Produto.semEstoque("Mouse", 50);
  var p2 = Produto.promocao("Teclado", 100, 10);

  p1.exibirInfo();
  p2.exibirInfo();
}