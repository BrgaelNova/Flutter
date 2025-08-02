import 'package:flutter/material.dart';
import 'package:toktik/domain/entities/video_post.dart';
import 'package:toktik/infrastructure/models/local_video_model.dart';
import 'package:toktik/shared/data/local_video_posts.dart';

class DiscoverProvider extends ChangeNotifier{

  //TODO: REPOSITORY, Datasource

  //pantalla de carga antes de cargar videos
  bool initialLoading = true;

  //lista de videos a los que vamos acudir
  List<VideoPost> videos = [];


  Future<void> loadNextPage() async {

    await Future.delayed(const Duration(seconds: 2));

    //el map barre los datos de videoPosts
    final List<VideoPost> newVideos = videoPosts.map(
      (video) => LocalVideoModel.fromJson(video).toVideoPostEntity()).toList();

    videos.addAll(newVideos);
    initialLoading = false;
    notifyListeners();
  }
}