import 'package:dio/dio.dart';
import 'package:trivia_master/models/quiz_model.dart';

class QuizRepository {
  static Dio dio = Dio(
    BaseOptions(baseUrl: 'https://opentdb.com/api.php?amount=10&category=27'),
  );

  static Future<List<QuizModel>> getAllData() async {
    try {
      final response = await dio.get('');
      final responseModel = ResponseModel.fromJson(response.data);
      return responseModel.questions;
    } catch (e) {
      throw Exception('Error$e');
    }
  }
}
