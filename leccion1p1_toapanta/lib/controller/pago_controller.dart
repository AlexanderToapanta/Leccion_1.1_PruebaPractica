import 'package:leccion1p1_toapanta/model/pago_model.dart';

class PagoController {
  String procesar(String edadStr, String antiguedadStr) {
    try {
      int edad = int.parse(edadStr);
      int antiguedad = int.parse(antiguedadStr);

      Empleado empleado = Empleado(edad, antiguedad);

      if (!empleado.validar()) {
        return "Error: Edad debe ser mayor a 0 y antigüedad no negativa";
      }

      int sueldo = empleado.calcularSueldo();
      return "\$${sueldo.toStringAsFixed(0)}";
    } catch (e) {
      return "Error: Ingrese números válidos";
    }
  }
}
