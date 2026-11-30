import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Boton propio",
      home: PantallaInicial(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PantallaInicial extends StatelessWidget {
  const new({super.key});

  imprimir(){
    print("Adios pringadillooo");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () => print("Fumar a fuego"),tooltip: "Fuma fumaaaa",child: Icon(Icons.smoking_rooms_rounded),),
      floatingActionButtonLocation: FloatingActionButtonLocation.miniEndTop,
      appBar: AppBar(title: Text("Zona de fumadores premium"),centerTitle: true,
      backgroundColor: Colors.amber,
      foregroundColor: Colors.white,
      elevation: 20.0,
      shadowColor: Colors.grey,
      leading: IconButton(onPressed: () => print("Pin Pan toma lacasitos"), icon: Icon(Icons.smoking_rooms_rounded)),
      actions: [
        IconButton(onPressed: () => print("Pin Pan toma lacasitos"), icon: Icon(Icons.smoking_rooms_rounded),tooltip: "Debes fumar 10 veces ao dia por salud"),
        IconButton(onPressed: () => print("Pin Pan toma lacasitos"), icon: Icon(Icons.smoking_rooms_rounded)),
      ],
      ),
      bottomSheet: const SizedBox(
  height: 180,
  child: Center(child: Text('AINDA NON FUMACHES ?')),
),
      body: Center(
        child: Text("Exemplo appp bar"),
        
      ) 
    );
  }
}




