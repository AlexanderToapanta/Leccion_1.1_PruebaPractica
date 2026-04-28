import 'package:flutter/material.dart';
import 'package:leccion1p1_toapanta/controller/pago_controller.dart';

class Label extends StatelessWidget {
  final String text;
  Label(this.text, {super.key});

  @override
  Widget build(BuildContext context) =>
      Text(text, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold));
}

class NumberField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  NumberField({super.key, required this.controller, required this.hint});

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    keyboardType: TextInputType.number,
    decoration: InputDecoration(labelText: hint, border: OutlineInputBorder()),
  );
}

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  PrimaryButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) =>
      ElevatedButton(onPressed: onPressed, child: Text(text));
}

class DoubleInput extends StatelessWidget {
  final TextEditingController edad, antiguedad;
  DoubleInput({super.key, required this.edad, required this.antiguedad});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: NumberField(controller: edad, hint: 'Edad'),
      ),
      SizedBox(width: 10),
      Expanded(
        child: NumberField(controller: antiguedad, hint: 'Antigüedad (años)'),
      ),
    ],
  );
}

class SueldoCard extends StatefulWidget {
  SueldoCard({super.key});

  @override
  State<SueldoCard> createState() => _SueldoCardState();
}

class _SueldoCardState extends State<SueldoCard> {
  final _edad = TextEditingController();
  final _antiguedad = TextEditingController();
  String _resultado = "";
  final _controller = PagoController();

  void _calcular() async {
    String resultado = _controller.procesar(_edad.text, _antiguedad.text);

    if (resultado.startsWith("Error")) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Datos inválidos"),
          content: Text(resultado),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _edad.clear();
                _antiguedad.clear();
              },
              child: Text("Reintentar"),
            )
          ],
        ),
      );
    } else {
      setState(() {
        _resultado = resultado;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Label("Cálculo de Sueldo Semanal"),
            SizedBox(height: 10),
            DoubleInput(edad: _edad, antiguedad: _antiguedad),
            SizedBox(height: 10),
            PrimaryButton(text: "Calcular", onPressed: _calcular),
            SizedBox(height: 10),
            if (_resultado.isNotEmpty)
              Text("Sueldo Semanal: $_resultado", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
          ],
        ),
      ),
    );
  }
}

class PagoPage extends StatelessWidget {
  PagoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cálculo de Sueldo XYZ"),
        backgroundColor: Colors.purple,
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: SueldoCard(),
      ),
    );
  }
}
