import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MaterialApp(
    home: PantallaContadorState(),
  ));
}

class PantallaContadorState extends StatefulWidget {
  const new({super.key});

  @override
  State<PantallaContadorState> createState() => _PantallaContadorStateState();
}

class _PantallaContadorStateState extends State<PantallaContadorState> {
  int _contador = 0;

  void incrementar(){
    setState(() {
    _contador++;
    print("Valor contador : $_contador");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text("Contador : $_contador"),
          ElevatedButton(onPressed: incrementar, child: Text("Incrementar contador"))
        ],
      )
    );
  }
}