import 'package:dio/dio.dart';
import 'package:movie_app/core/end_points.dart';
import 'package:movie_app/data/models/movies_model.dart';
import 'package:injectable/injectable.dart';

@singleton

class ApiManager {
 
  final Dio dio = Dio();
  Future<MoviesModel> getMovies({
    String? genre,
    String? sortBy,
    int limit = 20,
  }) async {
    var response = await dio.get(
      EndPoints.listMovies,
      queryParameters: {'limit': limit, 'genre': genre, 'sort_by': sortBy},
    );

    if (response.statusCode == 200) {
      return MoviesModel.fromJson(response.data);
    } else {
      throw Exception('Failed');
    }
  }
}
