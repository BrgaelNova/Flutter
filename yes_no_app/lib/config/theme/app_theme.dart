import 'package:flutter/material.dart';

const Color _customColor = Color.fromARGB(255, 147, 81, 213);

//Creamos un arreglo de colores
const List<Color> _colorThemes = [
  _customColor,
  Colors.blue,
  Colors.green,
  Colors.yellow,
  Colors.orange,
  Colors.pink,
];

class AppTheme {

  final int selectedColor;


  AppTheme({
    this.selectedColor = 0

    //Assert condicional que nos permite seleccionar un valor dentro del arreglo de _colorThemes
    }): assert(selectedColor >= 0 && selectedColor <= _colorThemes.length - 1, 'Colors must be between 0 and ${_colorThemes.length}');

  ThemeData theme() {
    return ThemeData(
      colorSchemeSeed: _colorThemes[selectedColor],
      
      //modo oscuro
      //brightness: Brightness.dark

      //modo claro
      brightness: Brightness.light,
    );
  }

}