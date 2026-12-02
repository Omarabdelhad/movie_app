import 'package:movie_app/data/models/movies_model.dart';

abstract interface class MoviesRepoInter {
  Future<MoviesModel> getMovies({
    String? genre,
    String? sortBy,
    int limit = 20,
  });
}
