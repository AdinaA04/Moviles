import 'package:flutter/material.dart';

const listaColores = <Color>[
  Colors.blue,
  Colors.teal,
  Colors.green,
  Colors.red,
  Colors.purple,
  Colors.deepPurple,
  Colors.orange,
  Colors.pink,
  Colors.pinkAccent,
];

class AppTheme {
  final int colorSeleccionado;

  AppTheme({this.colorSeleccionado = 0})
      : assert(colorSeleccionado >= 0, 'El color seleccionado debe ser mayor o igual que 0'),
        assert(colorSeleccionado < listaColores.length,
            'El color seleccionado debe ser menor que ${listaColores.length}');

  ThemeData getTheme() {
    final color = listaColores[colorSeleccionado];

    const borde = BorderRadius.only(
      bottomLeft: Radius.circular(10),
      topRight: Radius.circular(10),
    );

    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: color,

      appBarTheme: const AppBarTheme(centerTitle: true),

      inputDecorationTheme: InputDecorationTheme(
        floatingLabelStyle: TextStyle(color: color),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: color),
          borderRadius: borde,
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: color),
          borderRadius: borde,
        ),
        border: const OutlineInputBorder(borderRadius: borde),
      ),
    );
  }
}
