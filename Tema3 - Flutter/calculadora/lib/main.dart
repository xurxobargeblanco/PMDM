import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const FiestraCalculadora(),
    );
  }
}

class FiestraCalculadora extends StatefulWidget {
  const new({super.key});

  @override
  State<FiestraCalculadora> createState() => _FiestraCalculadoraState();
}

class _FiestraCalculadoraState extends State<FiestraCalculadora> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}


// Visor -> recibe el texto por el constructor

class Visor extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

// Teclado -> recibe callbacks del padre

class Teclado extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

// Tecla -> recibe texto + acción 

class Tecla extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}