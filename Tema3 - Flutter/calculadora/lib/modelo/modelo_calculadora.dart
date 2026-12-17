// MODELO: aquí temos toda a lóxica e os cálculos da calculadora
class ModeloCalculadora {

  // Variables que gardan os números e o operador seleccionado
  int _acumulado = 0;
  int _actual = 0;
  String? _operador;

  // Indica se estamos introducindo un número ou se xa rematamos
  bool _escribindo = false;

  // Indica se se produciu algún erro, por exemplo dividir entre cero
  bool _erro = false;

  // Devolve o texto que debe aparecer no visor
  String get visor {
    if (_erro) {
      return 'Error';
    } else if (_escribindo) {
      return '$_actual';
    } else {
      return '$_acumulado';
    }
  }

  // Engade un díxito ao número que estamos introducindo
  void premerDigito(int digito) {
    if (_erro) borrar();

    if (!_escribindo) {
      // Se comezamos un número novo, gardamos directamente o díxito
      _actual = digito;
      _escribindo = true;
    } else {
      // Se xa había un número, desprazamos as cifras e engadimos a nova
      _actual = _actual * 10 + digito;
    }
  }

  // Garda o operador e prepara a calculadora para recibir outro número
  void premerOperador(String operador) {
    if (_erro) return;

    if (_escribindo) {
      if (_operador != null) {
        // Se xa había unha operación pendente, resolvémola primeiro
        _acumulado = _operar(_acumulado, _operador.toString(), _actual);
      } else {
        _acumulado = _actual;
      }

      _escribindo = false;
    }

    _operador = operador;
  }

  // Realiza a operación cando prememos o botón de igual
  void calcular() {
    if (_erro || _operador == null) return;

    _acumulado = _operar(_acumulado, _operador.toString(), _actual);

    // Limpamos o operador porque xa se realizou o cálculo
    _operador = null;
    _escribindo = false;
  }

  // Deixa todos os valores da calculadora no seu estado inicial
  void borrar() {
    _acumulado = 0;
    _actual = 0;
    _operador = null;
    _escribindo = false;
    _erro = false;
  }

  // Método privado que realiza a operación correspondente
  int _operar(int a, String operador, int b) {
    switch (operador) {
      case '+':
        return a + b;

      case '-':
        return a - b;

      case '*':
        return a * b;

      case '/':
        // Comprobamos que o divisor non sexa cero
        if (b == 0) {
          _erro = true;
          return 0;
        }

        // Usamos ~/ para obter o resultado enteiro da división
        return a ~/ b;

      default:
        return b;
    }
  }
}