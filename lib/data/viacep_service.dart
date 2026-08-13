import 'dart:convert';
import 'package:viacepapp/model/endereco.dart';
// import do http
import 'package:http/http.dart' as http;

class ViacepService {
  static const String _baseUrl = 'https://viacep.com.br/ws';

  // vamos criar aqui todas as chamadas que queremos enviar para a API
  Future<Endereco> buscarCep(String cep) async {
    final cepLimpo = cep.replaceAll(
      RegExp(r'[^0-9]'),
      '',
    ); // regExp ta fazendo o filtro -> pega o valor do cep e o que estiver diferente de 0 e 9, vai limpar a variável

    // garantir que o tamanho do CEP é 8
    if (cepLimpo.length != 8) {
      throw Exception("O cep deve possuir 8 digitos");
    }

    // montando a uri que vamos fazer a chamada -> aqui passamos o cep da pesquisa (parâmetro enviar)
    final uri = Uri.parse('$_baseUrl/$cepLimpo/json');
    // http. métodos (post, get, etc) -> get vai pedir a uri que criamos >> podemos passar os parâmetros como header
    // await -> usamos pois o método é do tipo async e pq esperamos a resposta 
    final response = await http.get(
      uri,
      headers: {'Accept': 'application/json'},
    );

  // if com a resposta -> se for diferente de 200 é pq passou
    if(response.statusCode != 200){
      throw Exception("Não foi possível consultar o cep");
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    if(json['erro'] == true){
      throw Exception("CEP não encontrado");
    }   

    return Endereco.fromJson(json);
  }
}
