import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MiApp());
}

// Raíz da aplicación: o MaterialApp só se crea aquí, unha vez.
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

// Estrutura común das catro pantallas (Scaffold + AppBar).
// A cor de fondo e a do texto e das iconas defínense só aquí;
// cada pantalla pasa o seu título, contido, leading e actions.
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

// Pantalla inicial: benvida e acceso ás outras tres pantallas.
// Navigator.push abre cada destino sen pasarlle datos.
class PantallaInicial extends StatelessWidget {
  const PantallaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Fiestra(
    titulo: "Feira da ciencia",
    contido: const Center(child: Text("Benvidos a feira da ciencia"),),
    // O botón de leading leva á pantalla de información
    leading: IconButton(
      onPressed: () => Navigator.push(context,
        MaterialPageRoute(builder: (context) => const PantallaInformacion())), 
      icon: Icon(Icons.info_outline)),
      // Os botóns de actions levan a obradoiros e a contadores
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

// Ficha da feira: icona á esquerda e, á dereita, unha columna
// co nome, o lugar e o horario.
class PantallaInformacion extends StatelessWidget {
  const PantallaInformacion({super.key});

  @override
  Widget build(BuildContext context) {
    return Fiestra(
      titulo: "Información",
      // Navigator.pop volve á pantalla anterior
      leading: IconButton(onPressed: () => Navigator.pop(context), icon: Icon(Icons.arrow_back)),
      contido: Padding(
        padding: EdgeInsets.all(12),
        child: Row(
          // Aliña a icona co principio do texto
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

// Programa de obradoiros.
class PantallaObradoiros extends StatelessWidget {
  const PantallaObradoiros({super.key});

  // Cada obradoiro é un record (nome, hora): $1 é o nome e $2 a hora
  static const obradoiros = [
    ('Robots ABB e UR','10:00'),
    ('Química nuclear','11:00'),
    ('Satélites do noso espazo','13.00'),
    ('enerxías renovables','13:45')
  ];

  @override
  Widget build(BuildContext context) {
    return Fiestra(
      titulo: "Obradoiros", 
      leading: IconButton(onPressed: () => Navigator.pop(context), icon: Icon(Icons.arrow_back)),
      contido: 
        // ListView.builder constrúe cada fila só cando fai falta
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

// Contador reutilizable. A configuración chega polo construtor
// e o valor actual vive no State, así que cada instancia leva a súa conta.
class Contador extends StatefulWidget {
  final Color corTexto;
  final Color corFondo;
  final double ancho;
  final double altoo;
  final String textBoton;
  final int valorInicial;
  final int incremento;


  const Contador({
    required this.corTexto,
    required this.corFondo,
    required this.ancho,
    required this.altoo,
    required this.textBoton,
    required this.valorInicial,
    required this.incremento,
    super.key
    });

  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  int valor = 0;

  // widget non está dispoñible ao declarar o campo,
  // por iso o valor inicial se le aquí, unha soa vez.
  @override
  void initState(){
    super.initState();
    valor = widget.valorInicial;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.ancho,
      height: widget.altoo,
      color: widget.corFondo,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('$valor', style: TextStyle(fontSize: 20,color: widget.corTexto),),
          ElevatedButton(
            // setState avisa a Flutter de que debe repintar co novo valor
            onPressed: () => setState(() => valor += widget.incremento),
            child: Text(widget.textBoton))
        ],
      ),
    );
  }
}

// Tres contadores co mesmo widget e distinta configuración.
// O desprazamento permite chegar a todos nunha pantalla baixa.
class PantallaContadores extends StatelessWidget {
  const PantallaContadores({super.key});

  @override
  Widget build(BuildContext context) {
    return Fiestra(
      titulo: 'Contadores',
      leading: IconButton(onPressed: () => Navigator.pop(context), icon: Icon(Icons.arrow_back)),
      contido: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 16),
              Contador(
                corTexto: Colors.green.shade900,
                corFondo: Colors.green.shade50,
                ancho: 200, altoo: 100,
                textBoton: 'Sumar 1 visita',
                valorInicial: 0, incremento: 1,
              ),
              const SizedBox(height: 12),
              Contador(
                corTexto: Colors.blue.shade900,
                corFondo: Colors.blue.shade50,
                ancho: 220, altoo: 110,
                textBoton: 'Sumar 2 visitas',
                valorInicial: 2, incremento: 2,
              ),
              const SizedBox(height: 12),
              Contador(
                corTexto: Colors.purple.shade900,
                corFondo: Colors.purple.shade50,
                ancho: 240, altoo: 120,
                textBoton: 'Sumar 5 visitas',
                valorInicial: 5, incremento: 5,
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
