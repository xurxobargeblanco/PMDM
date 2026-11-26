import 'package:material_ui/material_ui.dart';

void main(){
    runApp(MiApp());
}

class MiApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Fiestra1(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Contador extends StatefulWidget {
  final String titulo;
  final int num;
  const new({required this.num, required this.titulo, super.key});

  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  int contador = 0;
  
  incrementar(){
    setState(() {
      contador += widget.num;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.titulo),),
      body: Center(child: Column(
        children: [
          Text("Contador $contador"),
          ElevatedButton(onPressed: incrementar, child: Text("Sumar ${widget.num}")),
        ],
      ))
    );
  }
}

class Fiestra1 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Fiestra 1"),),
      body: Center(child: ElevatedButton(
        onPressed: () {
          Navigator.push(context,
            MaterialPageRoute(builder: (context) => const Contador(num: 30, titulo: "Viva er betis"))
          );
        }
      , child: Text("Ir a contador"))),
    );
  }
}

