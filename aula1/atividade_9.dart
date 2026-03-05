Map<int, String> produtos = {
  1: "Mouse",
  2: "Teclado",
  3: "Monitor",
  4: "Notebook",
  5: "Impressora"
};

void buscar(int id) {
  if (produtos.containsKey(id)) {
    print(produtos[id]);
  } else {
    print("Produto não encontrado");
  }
}

void listar() {
  produtos.forEach((id, nome) {
    print("$id - $nome");
  });
}

void remover(int id) {
  produtos.remove(id);
}

void main() {
  listar();
  buscar(3);
  remover(2);
  listar();
}