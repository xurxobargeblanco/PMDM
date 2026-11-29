import 'package:flutter/material.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Fiestra1(),
    );
  }
}

class Fiestra1 extends StatelessWidget {
  const Fiestra1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fiestra 1')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const PanelContadores(
                  titulo: '=== PANEL DE 4 CONTADORES ===',
                ),
              ),
            );
          },
          child: const Text('Ir aos 4 contadores'),
        ),
      ),
    );
  }
}

class PanelContadores extends StatelessWidget {
  final String titulo;

  const PanelContadores({required this.titulo, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titulo)),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: ContadorCela(
                      corFondo: const Color.fromARGB(255, 56, 91, 119),
                      corTexto: const Color.fromARGB(255, 0, 15, 37),
                      textoBoton: 'Sumar +1',
                      incremento: 1,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ContadorCela(
                      corFondo: const Color.fromARGB(255, 148, 228, 150),
                      corTexto: const Color.fromARGB(255, 25, 90, 30),
                      textoBoton: 'Engadir +5',
                      incremento: 5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: ContadorCela(
                      corFondo: const Color.fromARGB(255, 58, 53, 40),
                      corTexto: Colors.brown,
                      textoBoton: 'Subir +10',
                      incremento: 10,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ContadorCela(
                      corFondo: const Color.fromARGB(255, 94, 33, 105),
                      corTexto: Colors.purple,
                      textoBoton: 'Incrementar +25',
                      incremento: 25,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ContadorCela extends StatefulWidget {
  final Color corFondo;
  final Color corTexto;
  final String textoBoton;
  final int incremento;

  const ContadorCela({
    required this.corFondo,
    required this.corTexto,
    required this.textoBoton,
    this.incremento = 1,
    super.key,
  });

  @override
  State<ContadorCela> createState() => _ContadorCelaState();
}

class _ContadorCelaState extends State<ContadorCela> {
  int valor = 0;

  void _incrementar() {
    setState(() {
      valor += widget.incremento;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: widget.corFondo,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Contador: $valor',
            style: TextStyle(
              color: widget.corTexto,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton(
            onPressed: _incrementar,
            child: Text(widget.textoBoton),
          ),
        ],
      ),
    );
  }
}