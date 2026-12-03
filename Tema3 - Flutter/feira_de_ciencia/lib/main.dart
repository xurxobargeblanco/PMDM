import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaInicial(),
    );
  }
}

class Fiestra extends StatelessWidget {
  final String titulo;
  final Widget contido;
  final Widget? leading;
  final List<Widget>? actions;
  
  const Fiestra({
    required this.titulo,
    required this.contido,
    this.leading ,
    this.actions,
    super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titulo),
        leading: leading,
        actions: actions,
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
        
      ),
      body: contido,
    );
  }
}

class PantallaInicial extends StatelessWidget {
  const PantallaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Fiestra(
    titulo: "Feira da ciencia",
    contido: const Center(child: Text("Benvidos a feira da ciencia"),),
    leading: IconButton(
      onPressed: () => Navigator.push(context,
        MaterialPageRoute(builder: (context) => const PantallaInformacion())), 
      icon: Icon(Icons.info_outline)),
      actions: [
        IconButton(
          onPressed: () => Navigator.push(context,
            MaterialPageRoute(builder: (context) => const PantallaObradoiros())),
          icon: Icon(Icons.event)
        ),
        IconButton(
          onPressed: () => Navigator.push(context,
            MaterialPageRoute(builder: (context) => const PantallaContadores())),
          icon: Icon(Icons.calculate)
        )
      ],
    );
  }
}

class PantallaInformacion extends StatelessWidget {
  const PantallaInformacion({super.key});

  @override
  Widget build(BuildContext context) {
    return Fiestra(
      titulo: "información",
      contido: Padding(
        padding: EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.push_pin),
            SizedBox(width: 12,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Feira da ciencia", style: TextStyle(fontWeight: FontWeight.bold)),
                Text('Lugar: pavillón municipal'),
                Text('Horario: de 10:00 a 14:00'),
              ],
            )
          ],
        ),
      )
    );
  }
}

class PantallaObradoiros extends StatelessWidget {
  const PantallaObradoiros({super.key});

  static const obradoiros = [
    ('Robots ABB e UR','10.00'),
    ('Química nuclear','11:00'),
    ('Satélites do noso espazo','13.00'),
    ('enerxías renovables','13:45')
  ];

  @override
  Widget build(BuildContext context) {
    return Fiestra(
      titulo: "Obradoiros", 
      contido: 
        ListView.builder(
          itemCount: obradoiros.length,
          itemBuilder: (context, indice) => ListTile(
            title: Text(obradoiros[indice].$1),
            subtitle: Text(obradoiros[indice].$2),
          )
        )
    );
  }
}

class PantallaContadores extends StatelessWidget {
  const PantallaContadores({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
