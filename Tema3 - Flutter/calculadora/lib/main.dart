import 'package:material_ui/material_ui.dart';

void main() => runApp(const MiApp());

class MiApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FiestraCalculadora(),
    );
  }
}

class FiestraCalculadora extends StatefulWidget {
  const new({super.key});

  @override
  State<FiestraCalculadora> createState() => _FiestraCalculadoraState();
}

class _FiestraCalculadoraState extends State<FiestraCalculadora> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}


// Visor -> recibe el texto por el constructor

class Visor extends StatelessWidget {
  final String texto;

  const new({
    required this.texto,
    super.key
    });

  @override
  Widget build(BuildContext context) {
    return Container(
        padding:const EdgeInsets.all(16),
        alignment: Alignment.centerRight,
        color: Colors.black,
        child: Text(
          texto,
          maxLines: 1,
          style: TextStyle(
            color: Colors.white 
          ),
        ),
    );
  }
}

// Teclado -> recibe callbacks del padre

class Teclado extends StatelessWidget {
  final VoidCallback aoCalcular;
  final VoidCallback aoBorrar;
  final void Function(int) aoPremerDigito;
  final void Function(String) aoPremerOperador;

  const new({
    required this.aoCalcular,
    required this.aoBorrar,
    required this.aoPremerDigito,
    required this.aoPremerOperador,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Tecla(texto: "+", aoPremer: aoPremerOperador))
          ],
        )
      ],
    );
  }
}

// Tecla -> recibe texto + acción 

class Tecla extends StatelessWidget {
  final Color? corFondo;
  final String texto;
  final VoidCallback aoPremer;

  const new({
    this.corFondo = Colors.blueGrey,
    required this.texto,
    required this.aoPremer,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: aoPremer,
      style: ElevatedButton.styleFrom(backgroundColor: corFondo),
      child: Text(
        texto,
        style: const TextStyle(fontSize: 24),
      )
    );
  }
}