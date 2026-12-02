import 'package:injectable/injectable.dart';
import 'package:movie_app/data/datasource_inter/movies_dao.dart';
import 'package:movie_app/data/models/movies_model.dart';
import 'package:movie_app/repository/movies_repo_inter.dart';
@Injectable(as: MoviesRepoInter )
 class MoviesRepoImpl implements MoviesRepoInter {
  MoviesDao moviesDao;
  MoviesRepoImpl(this.moviesDao);
@override
  Future<MoviesModel> getMovies({
    String? genre,
    String? sortBy,
    int limit = 20,
  })  {
   return moviesDao.getMovies(genre: genre,limit: limit,sortBy: sortBy);
  }
}
