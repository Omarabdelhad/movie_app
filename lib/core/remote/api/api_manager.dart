import 'package:dio/dio.dart';
import 'package:movie_app/core/end_points.dart';
import 'package:movie_app/screens/home/models/movies_model.dart';

abstract class ApiManager {
  static final Dio dio = Dio();
  static Future<MoviesModel> getMovies({
    String? genre,
    String? sortBy,
    int limit = 20,
  }) async {
    var response = await dio.get(
      EndPoints.listMovies,
      queryParameters: {
        'limit': limit,
        if (genre != null) 'genre': genre,
        if (sortBy != null) 'sort_by': sortBy,
      },
    );

    if (response.statusCode == 200) {
      return MoviesModel.fromJson(response.data);
    } else {
      throw Exception('Failed');
    }
  }
}
