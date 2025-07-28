//impm
import 'package:flutter/material.dart';

//stls
class CounterScreen extends StatefulWidget {

  const CounterScreen({super.key});

  //El statefulWidget manda a llamar al estado
  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {

  int clickCounter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter Screen'),
        centerTitle: true,
      ),
        body: Center(
          child: Column(
          
            //Esto hace que se aliniean los widgets a lo largo del eje
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('$clickCounter', style: TextStyle( fontSize: 150, fontWeight: FontWeight.w200),),

              //Usamos un ternarios que nos de una condicion si el clickCounter es igual a 1
              //Si lo es, se pone Un Click y si no lo es Clicks
              Text(clickCounter == 1 ? 'Un click' : 'Clicks', style: TextStyle( fontSize: 30),)
            ],
            ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            setState(() {
              clickCounter ++;
            });
          },
          child: Icon (Icons.plus_one),
          ),
      );
  }
}