import 'package:material_ui/material_ui.dart';
import 'tecla.dart';

// TECLADO: contén os botóns e recibe as accións do compoñente pai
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
        // Primeira fila: números do 7 ao 9 e multiplicación
        Row(
          children: [
            Expanded(child: Tecla(texto: "7", aoPremer: () => aoPremerDigito(7))),
            Expanded(child: Tecla(texto: "8", aoPremer: () => aoPremerDigito(8))),
            Expanded(child: Tecla(texto: "9", aoPremer: () => aoPremerDigito(9))),
            Expanded(child: Tecla(texto: "*", corFondo: Colors.orange, aoPremer: () => aoPremerOperador("*"))),
          ],
        ),

        // Segunda fila: números do 4 ao 6 e división
        Row(
          children: [
            Expanded(child: Tecla(texto: "4", aoPremer: () => aoPremerDigito(4))),
            Expanded(child: Tecla(texto: "5", aoPremer: () => aoPremerDigito(5))),
            Expanded(child: Tecla(texto: "6", aoPremer: () => aoPremerDigito(6))),
            Expanded(child: Tecla(texto: "/", corFondo: Colors.orange, aoPremer: () => aoPremerOperador("/"))),
          ],
        ),

        // Terceira fila: números do 1 ao 3 e suma
        Row(
          children: [
            Expanded(child: Tecla(texto: "1", aoPremer: () => aoPremerDigito(1))),
            Expanded(child: Tecla(texto: "2", aoPremer: () => aoPremerDigito(2))),
            Expanded(child: Tecla(texto: "3", aoPremer: () => aoPremerDigito(3))),
            Expanded(child: Tecla(texto: "+", corFondo: Colors.orange, aoPremer: () => aoPremerOperador("+"))),
          ],
        ),

        // Última fila: borrar, cero, calcular e resta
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
