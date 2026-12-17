import 'package:material_ui/material_ui.dart';
import '../modelo/modelo_calculadora.dart';
import '../widgets/visor.dart';
import '../widgets/teclado.dart';

class FiestraCalculadora extends StatefulWidget {
  const new({super.key});

  @override
  State<FiestraCalculadora> createState() => _FiestraCalculadoraState();
}

class _FiestraCalculadoraState extends State<FiestraCalculadora> {
  final ModeloCalculadora _modelo = ModeloCalculadora();

  void _premerDigito(int digito) {
    setState(() => _modelo.premerDigito(digito));
  }

  void _premerOperador(String operador) {
    setState(() => _modelo.premerOperador(operador));
  }

  void _calcular() {
    setState(() => _modelo.calcular());
  }

  void _borrar() {
    setState(() => _modelo.borrar());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora básica')),
      body: Column(
        children: [
          Visor(texto: _modelo.visor),
          Teclado(
            aoCalcular: _calcular,
            aoBorrar: _borrar,
            aoPremerDigito: _premerDigito,
            aoPremerOperador: _premerOperador,
          ),
        ],
      ),
    );
  }
}