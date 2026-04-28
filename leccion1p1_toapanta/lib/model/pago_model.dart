class Empleado {
  late int edad;
  late int antiguedad;

  Empleado(this.edad, this.antiguedad);

  bool validar() {
  return edad >= 18 && edad <= 65 && antiguedad >= 0 && antiguedad <= edad - 18;
}

  int  calcularSueldo() {
    if (!validar()) return 0;

    int sumaAntiguedad = (antiguedad * (antiguedad + 1)) ~/ 2;
    int sueldo = 35000 + edad + (100 * sumaAntiguedad);

    return sueldo;
  }
}
