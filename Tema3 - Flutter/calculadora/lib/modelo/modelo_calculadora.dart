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
    if (_erro || _operador == null || !_escribindo) return;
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