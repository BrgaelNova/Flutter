import 'package:flutter/material.dart';
import 'package:toktik/domain/entities/video_post.dart';
import 'package:toktik/presentation/widgets/shared/video_buttons.dart';
import 'package:toktik/presentation/widgets/video/fullscreen_player.dart';

class VideoScrollableView extends StatelessWidget {

  final List<VideoPost> videos;

  const VideoScrollableView({
    super.key,
    required this.videos
    });

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      scrollDirection: Axis.vertical, //hace el scroll vertical
      physics: const BouncingScrollPhysics(),
      
      itemCount: videos.length,
      itemBuilder:(context, index) {
        final VideoPost videoPost = videos[index];

        //el Stack adjunta los widgets unos sobre otros
        return Stack(
         
          children: [
           //trabajan junto al stack y nos ayuda definir la posicion del widget hijo 
        
           //Video Player + gradiante
           SizedBox.expand(
            child: FullscreenPlayer(
              caption: videoPost.caption,
              videoUrl: videoPost.videoUrl,
            ),
           ),
      
           //Botones
           Positioned(
            bottom: 40,
            right: 20,
            child: VideoButtons(video: videoPost)
            )
          ]
        );
      },
    );
  }
}