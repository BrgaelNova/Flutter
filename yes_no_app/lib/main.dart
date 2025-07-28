import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/config/theme/app_theme.dart';
import 'package:yes_no_app/presentation/providers/chat_provider.dart';
import 'package:yes_no_app/presentation/screens/chat/chat_screen.dart';

void main() => runApp(const MyApp());

// MyApp es el widget raíz de la aplicación, un StatelessWidget ya que su configuración no cambia.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MultiProvider es un widget de Provider que permite proveer múltiples instancias
    // de "providers" (gestores de estado) a los widgets hijos.
    // Al envolver toda la MaterialApp, todos los widgets en la aplicación
    // tendrán acceso a los providers definidos aquí.
    return MultiProvider(
      // La lista 'providers' define qué instancias de gestores de estado se van a proveer.
      providers: [
        // ChangeNotifierProvider es un tipo de provider que se usa con clases que extienden ChangeNotifier.
        // Cuando ChatProvider llame a notifyListeners(), los widgets que lo "escuchen" se reconstruirán.
        ChangeNotifierProvider(
            // La función 'create' es responsable de crear la instancia inicial del ChatProvider.
            // El '_' indica que no estamos usando el BuildContext que se pasa a esta función.
            create: (_) => ChatProvider()),
      ],
      // El 'child' de MultiProvider es la parte del árbol de widgets que tendrá acceso a los providers.
      child: MaterialApp(
        title: 'Yes No app', // Título de la aplicación.
        debugShowCheckedModeBanner: false, // Oculta la etiqueta "DEBUG" en la esquina superior derecha.

        // widget encargado de cambiar los colores
        // Aquí se aplica el tema de la aplicación usando una instancia de AppTheme.
        // selectedColor: 5 indica que se usará el color de acento en la posición 5 de la paleta.
        theme: AppTheme(selectedColor: 0).theme(),
        home: const ChatScreen(), // La pantalla inicial de la aplicación es ChatScreen.
      ),
    );
  }
}
