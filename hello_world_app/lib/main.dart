import 'package:flutter/material.dart';
import 'package:hello_world_app/presentation/screens/counter/counter_functions_screen.dart';
//import 'package:hello_world_app/presentation/screens/counter/counter_screen.dart';

void main () {
  runApp(const MyApp() );
}


//MyApp es StatelessWidget ya que sus propiedades no cambian con el tiempo
class MyApp extends StatelessWidget {
  
  //Constructor que implementa la inicializacion de la clase
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    //El const permite que la app no va a cambiar 
    return MaterialApp(

      //Este es para quitar el banner de arriba a la derecha de desarrollo
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color.fromARGB(255, 230, 0, 255)
      ) ,

      //Scaffold es una base de diseño basico, da las bases para colocar mas widgets
      home: const CounterFunctionsScreen()
    );
  }

}