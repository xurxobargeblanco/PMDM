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
        child: FittedBox(
          child: Text(
            texto,
            maxLines: 1,
            overflow:  TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white ,
              fontSize: 48
            ),
          ),
        )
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
            Expanded(child: Tecla(texto: "7", aoPremer: () => aoPremerDigito(7))),
            Expanded(child: Tecla(texto: "8", aoPremer: () => aoPremerDigito(8))),
            Expanded(child: Tecla(texto: "9", aoPremer: () => aoPremerDigito(9))),
            Expanded(child: Tecla(texto: "*", corFondo: Colors.orange, aoPremer: () => aoPremerOperador("*"))),
          ],
        ),
        Row(
          children: [
            Expanded(child: Tecla(texto: "4", aoPremer: () => aoPremerDigito(4))),
            Expanded(child: Tecla(texto: "5", aoPremer: () => aoPremerDigito(5))),
            Expanded(child: Tecla(texto: "6", aoPremer: () => aoPremerDigito(6))),
            Expanded(child: Tecla(texto: "/", corFondo: Colors.orange, aoPremer: () => aoPremerOperador("/"))),
          ],
        ),
        Row(
          children: [
            Expanded(child: Tecla(texto: "1", aoPremer: () => aoPremerDigito(1))),
            Expanded(child: Tecla(texto: "2", aoPremer: () => aoPremerDigito(2))),
            Expanded(child: Tecla(texto: "3", aoPremer: () => aoPremerDigito(3))),
            Expanded(child: Tecla(texto: "+", corFondo: Colors.orange, aoPremer: () => aoPremerOperador("+"))),
          ],
        ),
        Row(
          children: [
            Expanded(child: Tecla(texto: "AC", corFondo: Colors.grey, aoPremer: aoBorrar)),
            Expanded(child: Tecla(texto: "0", aoPremer: () => aoPremerDigito(0))),
            Expanded(child: Tecla(texto: "=", corFondo: Colors.grey, aoPremer: aoCalcular)),
            Expanded(child: Tecla(texto: "-", corFondo: Colors.orange, aoPremer: () => aoPremerOperador("-"))),
          ],
        ),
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
    this.corFondo,
    required this.texto,
    required this.aoPremer,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8),
      child: ElevatedButton(
        onPressed: aoPremer,
        style: ElevatedButton.styleFrom(backgroundColor: corFondo),
        child: Text(
          texto,
          style: const TextStyle(fontSize: 24),
        )
      )
    );
  }
}
