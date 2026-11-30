import 'package:material_ui/material_ui.dart';
void main(){
  runApp(MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Fiestra1(),
    );
  }
}

class Fiestra1 extends StatelessWidget {
  const Fiestra1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fiestra 1')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const PanelContadores(
                  
                ),
              ),
            );
          },
          child: const Text('Ir aos 4 contadores'),
        ),
      ),
    );
  }
}

class PanelContadores extends StatelessWidget {

  const PanelContadores({super.key,});

  @override
  Widget build(BuildContext context) {
    return  Scaffold();
  }
}

class Contador extends StatefulWidget {

  final Color corFondo;
  final Color corLetra;
  final String texto;
  final int incremento;

  const Contador({
    required this.corFondo,
    required this.corLetra,
    required this.texto,
    this.incremento = 1,
    super.key,
  });
  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  int valor = 0;

  void incrementar(){
    setState(() {
      valor += widget.incremento;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: widget.corFondo
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Contador $valor", style: TextStyle(
            color: widget.corLetra,
            fontSize: 20,
            fontWeight: FontWeight.bold
          ),),
          SizedBox(height: 15,),
          ElevatedButton(onPressed: incrementar, child: Text(widget.texto))
        ],
      ),
    );
  }
}