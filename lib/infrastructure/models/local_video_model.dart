//nos ayuda a mappear como luce el local_video_posts.dart

import 'package:toktik/domain/entities/video_post.dart';

class LocalVideoModel {

  final String name;
  final String videoUrl;
  final int likes;
  final int views;

  LocalVideoModel({
    required this.name, 
    required this.videoUrl, 
    this.likes = 0, 
    this.views = 0,
    });

  //este metodo toma un mapper de datos y los inicializa en una instancia LocalVideoModel
  factory LocalVideoModel.fromJson(Map<String, dynamic> json) => LocalVideoModel(
    name: json['name'] ?? 'No video', 
    videoUrl: json['videoUrl'],
    likes: json['likes'] ?? 0,
    views: json['views'] ?? 0,
    );

  //sirve para convertir el LocalVideoPost a una entity VideoPost de mi dominio
  VideoPost toVideoPostEntity() => VideoPost(
    caption: name,
    videoUrl: videoUrl,
    likes: likes,
    views: views
  );


}