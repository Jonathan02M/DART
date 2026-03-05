// Crie variáveis usando 'var' para armazenar: seu nome (String), sua idade
// (int), sua altura em metros (double) e se você gosta de programar (bool).
// Imprima todas as variáveis e seus tipos usando runtimeType.
 
class Produto {
  String nome;
  double preco;
  bool importado;
  int quantidadeEstoque;
 
  Produto(this.nome, this.preco, this.importado, this.quantidadeEstoque);
 
  void dossie() {
    print('--- Informações do Produto ---');
    print('Nome: $nome');
    print('Preço: R\$ $preco');
    print('Importado: ${importado ? "Sim" : "Não"}');
    print('Estoque: $quantidadeEstoque unidades');
  }
}
 
void main() {
  var p1 = Produto('Teclado', 150.0, true, 10);
  p1.dossie();
  
}