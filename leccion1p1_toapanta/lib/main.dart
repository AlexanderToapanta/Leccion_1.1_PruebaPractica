import 'package:flutter/material.dart';
import 'package:leccion1p1_toapanta/view/pago_view.dart';

void main() {
  runApp(const AppAtomic());
}

class AppAtomic extends StatelessWidget {
  const AppAtomic({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Atomic Design',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: PagoPage(),
    );
  }
}
