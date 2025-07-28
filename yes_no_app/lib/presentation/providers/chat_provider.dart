import 'package:flutter/material.dart';
import 'package:yes_no_app/config/helpers/get_yes_no_answer.dart';
import 'package:yes_no_app/domain/entities/message.dart';

//notifica cuando hay cambios
class ChatProvider extends ChangeNotifier {

  final chatScrollController = ScrollController();
  final getYesNoAnswer = GetYesNoAnswer();
  
  List<Message> messageList = [
    Message(text: 'Hola amor', fromWho: FromWho.mine),
    Message(text: 'Ya llegaste a la casa?', fromWho: FromWho.mine)
  ];

  //cuando la persona manda un mensaje cae en este metodo 
  Future<void> sendMessage( String text) async {
    
    if(text.isEmpty) return;

    //un texto mio se agrega a la lista de mensajes
    final newMessage = Message(text: text, fromWho: FromWho.mine);
    messageList.add(newMessage);

    if(text.endsWith('?')) {
      herReply();
    }

    //se le notifica al chatscreen que hubo un cambio
    notifyListeners();
    moveScrollToBottom();
  }

  //esto se va a lanzar si es una pregunta ???
  Future<void> herReply() async {
    final herMessage = await getYesNoAnswer.getAnswer();
    messageList.add(herMessage);
    notifyListeners();
    moveScrollToBottom();
  }


  Future<void> moveScrollToBottom() async {
    await Future.delayed(const Duration(milliseconds: 100));

    chatScrollController.animateTo(
        chatScrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut
    );
  }

}