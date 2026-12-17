import 'package:material_ui/material_ui.dart';
import 'vistas/fiestra_calculadora.dart';
void main() => runApp(const MiApp());

// Clase principal da aplicación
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

