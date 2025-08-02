import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toktik/presentation/providers/discover_provider.dart';
import 'package:toktik/presentation/widgets/shared/video_scrollable_view.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // context.watch<>() se usa para obtener una instancia de un Provider
    // y hacer que este widget (DiscoverScreen) "escuche" los cambios en ese Provider.
    // Cuando el DiscoverProvider llame a notifyListeners(), este widget se reconstruirá.
    final discoverProvider = context.watch<DiscoverProvider>(); 

    //widget para ver los videos de forma scrolleable
    return Scaffold(
      body: discoverProvider.initialLoading 
        ? const Center(child: CircularProgressIndicator(strokeWidth: 2,),)
        : VideoScrollableView(videos: discoverProvider.videos,) 
    );
  }
}