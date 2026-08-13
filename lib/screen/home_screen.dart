import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:viacepapp/components/endereco_card.dart';
import 'package:viacepapp/data/viacep_service.dart';
import 'package:viacepapp/model/endereco.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // variavel de controle do input do formulario -> controller da caixa de texto
  final TextEditingController _cepController = TextEditingController();
  // instância da service para fazermos a busca
  final ViacepService _viacepService = ViacepService();

  // variaveis de controle
  // objeto
  Endereco? _endereco;
  // mensagem de erro
  String? _mensagemErro;
  // ver se está carregando ou não
  bool _carregando = false;

  // fazer a busca
  Future<void> _buscarCep() async {
    // mudar estado -> toda veez que clicar no botão vai zerar a variável
    setState(() {
      _carregando = true;
      _mensagemErro = null;
      _endereco = null;
    });

    try {
      final endereco = await _viacepService.buscarCep(_cepController.text);
      //  se conseguir - atualiza o setState
      setState(() {
        _endereco = endereco;
      });
    } catch (erro) {
      setState(() {
        _mensagemErro = erro.toString();
      });
    } finally {
      setState(() {
        _carregando = false;
      });
    }
  }

  // quando usuário clicar no botão de limpar
  void _limpar() {
    _cepController.clear();
    setState(() {
      _endereco = null;
      _mensagemErro = null;
      _carregando = false;
    });
  }

  // se nçao vamos mais utilizar -> listener -> evitamos ter problema no app >> como se fechassemos a conexão com o banco de dados
  @override
  void dispose() {
    _cepController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // estrutura da tela
    return Scaffold(
      appBar: AppBar(title: const Text('Consulta de Cep')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _cepController,
                enabled:
                    !_carregando, // se tiver carregando, deixa desabilitado
                keyboardType: TextInputType.number, //carregar teclado numérico
                textInputAction: TextInputAction.search, // icone de busca
                maxLength: 8,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(8),
                ],
                decoration: const InputDecoration(
                  labelText: "CEP",
                  hintText: "Exemplo: 0100100",
                  prefixIcon: Icon(Icons.pin_drop_outlined),
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (_) {
                  if (!_carregando) {
                    _buscarCep();
                  }
                },
              ),

              const SizedBox(height: 16),

              FilledButton.icon(
                onPressed: _carregando ? null : _buscarCep,
                icon: _carregando
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.search),
                label: Text(_carregando ? 'Consultando...' : 'Consultar CEP'),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: _carregando ? null : _limpar,
                child: const Text("Limpar"),
              ),
            
            // se for diferente de null - deu algum problema
            if(_mensagemErro != null) ...[
              SizedBox(height: 16,),
              Text(_mensagemErro!),
            ],

            if (_endereco != null) ... [
              SizedBox(height: 24,),
              EnderecoCard(endereco: _endereco!),
            ]


            ],
          ),
        ),
      ),
    );
  }
}
