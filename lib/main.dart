import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora de Média',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF3F3F3),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: const MediaCalculatorPage(),
    );
  }
}

class MediaCalculatorPage extends StatefulWidget {
  const MediaCalculatorPage({super.key});

  @override
  State<MediaCalculatorPage> createState() => _MediaCalculatorPageState();
}

class _MediaCalculatorPageState extends State<MediaCalculatorPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nota1Controller = TextEditingController();
  final TextEditingController _nota2Controller = TextEditingController();
  final TextEditingController _nota3Controller = TextEditingController();

  String nomeResultado = '';
  String emailResultado = '';
  List<String> notasResultado = ['-', '-', '-'];
  String mediaResultado = '';

  @override
  void dispose() {
    _nomeController.dispose();
    _emailController.dispose();
    _nota1Controller.dispose();
    _nota2Controller.dispose();
    _nota3Controller.dispose();
    super.dispose();
  }

  void _calcularMedia() {
    if (!_formKey.currentState!.validate()) return;

    final double nota1 = double.parse(_nota1Controller.text.replaceAll(',', '.'));
    final double nota2 = double.parse(_nota2Controller.text.replaceAll(',', '.'));
    final double nota3 = double.parse(_nota3Controller.text.replaceAll(',', '.'));
    final double media = (nota1 + nota2 + nota3) / 3;

    setState(() {
      nomeResultado = _nomeController.text.trim();
      emailResultado = _emailController.text.trim();
      notasResultado = [
        nota1.toStringAsFixed(1),
        nota2.toStringAsFixed(1),
        nota3.toStringAsFixed(1),
      ];
      mediaResultado = media.toStringAsFixed(2);
    });
  }

  void _limparCampos() {
    _formKey.currentState?.reset();
    _nomeController.clear();
    _emailController.clear();
    _nota1Controller.clear();
    _nota2Controller.clear();
    _nota3Controller.clear();

    setState(() {
      nomeResultado = '';
      emailResultado = '';
      notasResultado = ['-', '-', '-'];
      mediaResultado = '';
    });
  }

  InputDecoration _buildDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: Color(0xFFD0D0D0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: Colors.blue, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Avaliação 3'),
        centerTitle: false,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'CALCULADOR DE MÉDIA',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _nomeController,
                decoration: _buildDecoration('NOME'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Informe o nome';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: _buildDecoration('eMAIL'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Informe o e-mail';
                  }
                  if (!value.contains('@')) {
                    return 'E-mail inválido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _nota1Controller,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: _buildDecoration('Nota 1'),
                      validator: _validarNota,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextFormField(
                      controller: _nota2Controller,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: _buildDecoration('Nota 2'),
                      validator: _validarNota,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextFormField(
                      controller: _nota3Controller,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: _buildDecoration('Nota 3'),
                      validator: _validarNota,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 46,
                child: ElevatedButton(
                  onPressed: _calcularMedia,
                  child: const Text(
                    'CALCULA MÉDIA',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Resultado:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text('Nome: $nomeResultado', style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 6),
              Text('eMail: $emailResultado', style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 6),
              Text(
                'Notas: ${notasResultado[0]}   -   ${notasResultado[1]}   -   ${notasResultado[2]}',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 6),
              Text('Média: $mediaResultado', style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 24),
              SizedBox(
                height: 46,
                child: ElevatedButton(
                  onPressed: _limparCampos,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text(
                    'APAGA OS CAMPOS',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _validarNota(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Obrigatória';
    }

    final nota = double.tryParse(value.replaceAll(',', '.'));
    if (nota == null) {
      return 'Inválida';
    }
    if (nota < 0 || nota > 10) {
      return '0 a 10';
    }
    return null;
  }
}