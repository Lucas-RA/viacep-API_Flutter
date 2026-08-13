// declarando a classe
class Endereco {
  // declarando os atributos
  //fizemos assim pois não precisam ter getter e setter
  final String cep;
  final String logradouro;
  final String complemento;
  final String bairro;
  final String localidade;
  final String uf;
  final String ddd;

  // precisamos inicializar
  // criamos construtores
  Endereco({
    required this.cep,
    required this.logradouro,
    required this.complemento,
    required this.bairro,
    required this.localidade,
    required this.uf,
    required this.ddd,
  });

// mapeando os parâmetros
  factory Endereco.fromJson(Map<String, dynamic> json){
      return Endereco(
        // fazemos o mapeamento dos campos
        cep: json['cep'] ?? '',    // vai tentar pegar dentro do objeto json esse valor 
        logradouro: json['logradouro'] ?? '',
        complemento: json['complemento'] ?? '',
        bairro: json['bairro'] ?? '',
        localidade: json['localidade'] ?? '',
        uf: json['uf'] ?? '',
        ddd: json['ddd'] ?? '',      
      );
   }
}
