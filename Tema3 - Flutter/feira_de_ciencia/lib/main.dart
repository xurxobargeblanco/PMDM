import 'package:material_ui/material_ui.dart';

void main() {
  runApp(Fiestra1(titulo: "Feira da ciencia",contido: Text("Olaaaa"),));
}

class Fiestra1 extends StatelessWidget {
  final String titulo;
  final Widget contido;
  
  const new({required this.titulo,required this.contido ,super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
      appBar: AppBar(
        title: Text(titulo),
        leading: Icon(Icons.info_outline),
        backgroundColor:const Color.fromARGB(255, 75, 62, 174),
        actions: [
          IconButton(onPressed: onPressed, icon: Icon(Icons.event)),
          IconButton(onPressed: onPressed, icon: Icon(Icons.calculate))
        ],
        foregroundColor: Colors.white,
      ),
      body: Column(children: [
        contido
      ],),
    ),
    );
  }
}


