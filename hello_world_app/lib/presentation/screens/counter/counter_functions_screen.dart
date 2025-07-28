//impm
import 'package:flutter/material.dart';

//stls
class CounterFunctionsScreen extends StatefulWidget {

  const CounterFunctionsScreen({super.key});

  //El statefulWidget manda a llamar al estado
  @override
  State<CounterFunctionsScreen> createState() => _CounterFunctionsScreenState();
}

class _CounterFunctionsScreenState extends State<CounterFunctionsScreen> {

  int clickCounter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter Functions'),
        centerTitle: true,
        
        //leading pone el icono a la izquierda
        leading: IconButton(
          onPressed: () {} , 
          icon: Icon( Icons.refresh_rounded)),


        //actions pone el icono a la derecha
        actions: [
          IconButton(
          onPressed: () {
            setState(() {
              clickCounter = 0;
            });
          } , 
          icon: Icon( Icons.refresh_rounded)),
        ], 
      ),
        body: Center(
          child: Column(
          
            //Esto hace que se aliniean los widgets a lo largo del eje
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('$clickCounter', style: TextStyle( fontSize: 150, fontWeight: FontWeight.w200),),

              //Usamos un ternarios que nos de una condicion si el clickCounter es igual a 1
              //Si lo es, se pone Un Click y si no lo es Clicks
              Text(clickCounter == 1 ? 'Un click' : 'Clicks', style: TextStyle( fontSize: 30), ),

              SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomButton(
                    icon: Icons.exposure_minus_1_outlined,
                    onPressed: () {
                      if (clickCounter == 0) return;
                      setState(() {
                        clickCounter--;
                      });
                    },
                  ),
                  SizedBox(width: 20),
                  CustomButton(
                    icon: Icons.refresh_rounded,
                    onPressed: () {
                      setState(() {
                        clickCounter = 0;
                      });
                    },
                  ),
                  SizedBox(width: 20),
                  CustomButton(
                    icon: Icons.plus_one,
                    onPressed: () {
                      setState(() {
                        clickCounter++;
                      });
                    },
                  ),
                ],
              ),
            ],
            ),
        ),
      );
  }
}

class CustomButton extends StatelessWidget {

  final IconData icon;
  final VoidCallback? onPressed;

  const CustomButton({
    super.key, 
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      
      //Cambiamos la forma de los botones, en este caso circulares
      shape: const StadiumBorder(),
      
      //Elevation añade sombreado en los botones
      elevation:10,
      backgroundColor: Color.fromRGBO(2, 200, 255, 0.6),
      onPressed: onPressed,
      child: Icon(icon),
    );
  }
}