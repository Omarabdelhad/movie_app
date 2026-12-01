import 'package:injectable/injectable.dart';
import 'package:movie_app/core/remote/api/api_manager.dart';
import 'package:movie_app/data/datasource_inter/movies_dao.dart';
import 'package:movie_app/data/models/movies_model.dart';
@Injectable(as: MoviesDao)
class MoviesApiDaoImpl implements MoviesDao {
  ApiManager apiManager;
  MoviesApiDaoImpl(this.apiManager);
  @override
  Future<MoviesModel> getMovies({
    String? genre,
    String? sortBy,
    int limit = 20,
  }) async {
    var response = await apiManager.getMovies(
      genre: genre,
      limit: limit,
      sortBy: sortBy,
    );
    return response;
  }
}
