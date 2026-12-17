import 'package:material_ui/material_ui.dart';

// TECLA: compoñente reutilizable para crear todos os botóns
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
        // Executamos a acción que recibimos ao premer o botón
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