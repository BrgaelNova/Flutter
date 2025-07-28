import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/domain/entities/message.dart';
import 'package:yes_no_app/presentation/providers/chat_provider.dart';
import 'package:yes_no_app/presentation/widgets/chat/her_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/chat/my_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/shared/mesasge_field_box.dart'; 

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: CircleAvatar(
            //agrgamos una imagen al circleavatar que es una pfp
            backgroundImage: NetworkImage('https://files.shapes.inc/api/files/avatar_120f9c44-5e03-4770-bcf4-de5313e80c78.png'),
          ),
        ),
        title: Text('Frieren ˚ʚ♡ɞ˚'),
      ),
      body: _ChatView(),
    );
  }

}

class _ChatView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    // esta línea accede a la instancia de ChatProvider que fue proveída por MultiProvider.
    // 'context.watch<ChatProvider>()' hace que este widget (_ChatView) "escuche" los cambios
    // en ChatProvider. Cada vez que ChatProvider llame a notifyListeners(),
    // este widget y sus hijos que dependan de él se reconstruirán.
    final chatProvider = context.watch<ChatProvider>();

    //Envolvemos la columna en un SafeArea para que el contenido no se monte ni arriba ni abajo
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          children: [
            Expanded(
              //Listview builder
              child: ListView.builder(
                controller: chatProvider.chatScrollController,
                itemCount: chatProvider.messageList.length,
                itemBuilder: (context, index) {
                  final message = chatProvider.messageList[index];

                  return (message.fromWho == FromWho.hers)
                    ? HerMessageBubble(message: message,)
                    : MyMessageBubble(message: message,);
              },),
            ),
            MessageFieldBox(
              onValue: chatProvider.sendMessage,
            )
          ],
        ),
      ),
    );
  }
}