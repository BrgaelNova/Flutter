import 'package:flutter/material.dart';
import 'package:yes_no_app/domain/entities/message.dart';

class MyMessageBubble extends StatelessWidget {
  
  final Message message;

  const MyMessageBubble({
    super.key,
    required this.message
    });

  @override
  Widget build(BuildContext context) {
    
    //busca el tema dentro del contexto
    final colors = Theme.of(context).colorScheme;
    
    return Column(
      //pone los mensajes a la derecha
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          decoration: BoxDecoration(
            color:  colors.primary,
            borderRadius: BorderRadius.circular(20)
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: Text(
              message.text, 
              style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255)),),
          ),
        ),

        //encerramos los mensajes en cajas independientes
        const SizedBox(height: 5,)
      ],
    );
  }
}