import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MediaAlunoApp());
}

class MediaAlunoApp extends StatelessWidget {
  const MediaAlunoApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Média do Aluno',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const TelaMedia(),
    );
  }
}

class TelaMedia extends StatefulWidget {
  const TelaMedia({Key? key}) : super(key: key);

  @override
  State<TelaMedia> createState() => _TelaMediaState();
}

class _TelaMediaState extends State<TelaMedia> {
  final List<TextEditingController> _controllers =
      List.generate(4, (_) => TextEditingController());

  String? _erro;
  double? _media;
  String? _mensagem;
  Color _corResultado = Colors.black;

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _calcularMedia() {
    final notas = <double>[];

    // Validação: todos os campos preenchidos com números entre 0 e 10
    for (int i = 0; i < _controllers.length; i++) {
      final texto = _controllers[i].text.trim().replaceAll(',', '.');

      if (texto.isEmpty) {
        _mostrarErro('Preencha todos os campos (falta a Nota ${i + 1}).');
        return;
      }

      final nota = double.tryParse(texto);
      if (nota == null) {
        _mostrarErro('A Nota ${i + 1} não é um número válido.');
        return;
      }

      if (nota < 0 || nota > 10) {
        _mostrarErro('A Nota ${i + 1} deve estar entre 0 e 10.');
        return;
      }

      notas.add(nota);
    }

    final media = notas.reduce((a, b) => a + b) / notas.length;

    String mensagem;
    Color cor;

    if (media < 6) {
      mensagem = 'Você ficou com R. Precisa estudar muito!';
      cor = Colors.red;
    } else if (media < 9) {
      mensagem = 'Você ficou com B. Precisa estudar um pouco mais!';
      cor = Colors.orange;
    } else {
      mensagem = 'Você ficou com MB. Foi aprovado com excelência!';
      cor = Colors.green;
    }

    setState(() {
      _erro = null;
      _media = media;
      _mensagem = mensagem;
      _corResultado = cor;
    });
  }

  void _mostrarErro(String erro) {
    setState(() {
      _erro = erro;
      _media = null;
      _mensagem = null;
    });
  }

  Widget _campoNota(int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: _controllers[index],
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: 'Nota ${index + 1}',
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Média do Aluno'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (int i = 0; i < 4; i++) _campoNota(i),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _calcularMedia,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Calcular Média',
                  style: TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 24),
            if (_erro != null)
              Text(
                _erro!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red, fontSize: 16),
              ),
            if (_media != null) ...[
              Text(
                'Média: ${_media!.toStringAsFixed(2)}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                _mensagem!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: _corResultado,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}