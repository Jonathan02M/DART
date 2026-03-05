class ContaBancaria {
  String titular;
  double saldo;

  ContaBancaria(this.titular, this.saldo);

  void depositar(double valor) {
    saldo += valor;
  }

  void sacar(double valor) {
    saldo -= valor;
  }
}

class ContaPoupanca extends ContaBancaria {
  ContaPoupanca(String titular, double saldo) : super(titular, saldo);

  void aplicarRendimento(double taxa) {
    saldo += saldo * taxa;
  }
}

void main() {
  var conta = ContaPoupanca("Jonathan", 1000);

  conta.depositar(500);
  conta.aplicarRendimento(0.1);

  print("Saldo: ${conta.saldo}");
}