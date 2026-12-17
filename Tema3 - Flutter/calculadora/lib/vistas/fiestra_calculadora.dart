import 'package:material_ui/material_ui.dart';
import '../modelo/modelo_calculadora.dart';
import '../widgets/visor.dart';
import '../widgets/teclado.dart';

// Ventá principal da calculadora
class FiestraCalculadora extends StatefulWidget {
  const new({super.key});

  @override
  State<FiestraCalculadora> createState() => _FiestraCalculadoraState();
}

class _FiestraCalculadoraState extends State<FiestraCalculadora> {

  // Creamos o modelo onde se controla o funcionamento da calculadora
  final ModeloCalculadora _modelo = ModeloCalculadora();

  // Cada botón chama ao método correspondente do modelo
  // Usamos setState para actualizar a pantalla cando cambia algún valor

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
          // Mostramos no visor o valor que ten actualmente o modelo
          Visor(texto: _modelo.visor),

          // Enviamos os métodos anteriores ao teclado mediante callbacks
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