import 'package:material_ui/material_ui.dart';

// VISOR: recibe o texto que ten que mostrar mediante o constructor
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
        // Axusta o tamaño do texto para que non saia dos límites do visor
        child: Text(
          texto,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.white,
            fontSize: 48
          ),
        ),
      )
    );
  }
}