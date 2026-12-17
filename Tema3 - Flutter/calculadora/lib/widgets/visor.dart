import 'package:material_ui/material_ui.dart';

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