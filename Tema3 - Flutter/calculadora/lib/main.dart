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
        padding: EdgeInsets.all(16),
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
      padding: EdgeInsets.all(5),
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

class ModeloCalculadora {
  int _acumulado = 0;       
  int _actual = 0;          
  String? _operador;        
  bool _escribindo = false; 
  bool _erro = false;

  String get visor {
    if (_erro) { return 'Error'; } 
    else if (_escribindo) { return '$_actual'; } 
    else { return '$_acumulado'; }
  }

  void premerDigito(int digito) {
    if (_erro) { borrar(); }
    if (!_escribindo) {
      _actual = digito;
      _escribindo = true;
    } else { _actual = _actual * 10 + digito; }
  }

  void premerOperador(String operador) {
    if (_erro) return;

    if (_escribindo) {
      if (_operador != null) {
        _acumulado = _operar(_acumulado, _operador.toString(), _actual);
      } else {
        _acumulado = _actual;
      }
      _escribindo = false;
    }

    _operador = operador;
  }

  void calcular() {
    if (_erro || _operador == null) return;

    _acumulado = _operar(_acumulado, _operador.toString(), _actual);
    _operador = null;
    _escribindo = false;
  }

  void borrar() {
    _acumulado = 0;
    _actual = 0;
    _operador = null;
    _escribindo = false;
    _erro = false;
  }

  int _operar(int a, String operador, int b) {
    switch (operador) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '*':
        return a * b;
      case '/':
        if (b == 0) {
          _erro = true;
          return 0;
        }
        return a ~/ b;
      default:
        return b;
    }
  }
}
