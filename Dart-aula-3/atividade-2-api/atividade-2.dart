import 'dart:convert';
import 'package:http/http.dart' as http;

Future<void> buscarClima(String cidade) async {

  String apiKey = "9a7225253b6f4315ae3234046261103";

  String url =
      "https://api.weatherapi.com/v1/current.json?key=$apiKey&q=$cidade&lang=pt";

  try {
    final resposta = await http.get(Uri.parse(url));

    if (resposta.statusCode == 200) {
      final dados = jsonDecode(resposta.body);

      final cidadeNome = dados["location"]["name"];
      final temperatura = dados["current"]["temp_c"];
      final condicao = dados["current"]["condition"]["text"];

      print(" Cidade: $cidadeNome");
      print(" Temperatura: $temperatura°C");
      print("Condição: $condicao");

    } else {
      print("Erro na requisição: ${resposta.statusCode}");
    }

  } catch (e) {
    print("Erro ao buscar clima: $e");
  }
}

Future<void> main() async {

  print("Consultando clima...\n");

  await buscarClima("Joinville");

}