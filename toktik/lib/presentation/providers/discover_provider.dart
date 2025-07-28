import 'package:flutter/material.dart';
import 'package:toktik/domain/entities/video_post.dart';

class DiscoverProvider extends ChangeNotifier{

  //pantalla de carga antes de cargar videos
  bool initialLoading = true;

  //lista de videos a los que vamos acudir
  List<VideoPost> videos = [];


  Future<void> loadNextPage() async {

    notifyListeners();
  }








}