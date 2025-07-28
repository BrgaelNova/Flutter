import 'package:dio/dio.dart';
import 'package:yes_no_app/domain/entities/message.dart';
import 'package:yes_no_app/infrastructure/models/yes_no_model.dart';

class GetYesNoAnswer {

  final _dio = Dio();

  Future<Message> getAnswer() async {
    //se hace la peticion
    final response = await _dio.get('https://yesno.wtf/api');

    //mandamos a llamar el map del yes_no_model
    final yesNoModel = YesNoModel.fromJsonMap(response.data);

    //retorna la respuesta de yes_no_model
    return yesNoModel.toMessageEntity();
  }




}