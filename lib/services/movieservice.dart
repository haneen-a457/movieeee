import 'package:dio/dio.dart';
import 'package:flutter_application_1/models/moviemodel.dart';

class Movieservice {
  static Dio dio = Dio();
  static Future<Movies> RequestMovies() async {
    try {
      Response response = await dio.get(
        "https://apimovie.runasp.net/api/Movies",
      );
      return Movies.fromjson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (error) {
      throw Exception(error.toString());
    }
  }
}
