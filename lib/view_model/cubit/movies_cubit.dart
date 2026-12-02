import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:movie_app/core/remote/api/api_manager.dart';
import 'package:movie_app/data/models/movies_model.dart';
import 'package:movie_app/repository/movies_repo_inter.dart';
import 'package:movie_app/view_model/cubit/movies_states.dart';
@injectable
class MoviesCubit extends Cubit<MoviesStates> {
  MoviesCubit(this.moviesRepoInter) : super(LoadingState());
  MoviesRepoInter moviesRepoInter;

  List<Movies> carouselMovies = [];
  List<Movies> genreMovies = [];

  String selectedGenre = 'Action';

  Future<void> getCarouselMovies() async {
    try {
      final response = await moviesRepoInter.getMovies(
        sortBy: 'date_added',
        limit: 40,
      );

      if (response.status != 'ok') {
        emit(FailureState(response.statusMessage ?? 'Something went wrong'));
        return;
      }

      carouselMovies =
          response.data?.movies?.whereType<Movies>().toList() ?? [];

      emit(
        SuccessState(carouselMovies: carouselMovies, genreMovies: genreMovies),
      );
    } catch (e) {
      emit(FailureState(e.toString()));
    }
  }

  Future<void> getGenreMovies(String genre) async {
    selectedGenre = genre;

    emit(
      SuccessState(carouselMovies: carouselMovies, genreMovies: genreMovies),
    );

    try {
      final response = await moviesRepoInter.getMovies(genre: genre, limit: 40);

      if (response.status != 'ok') {
        emit(FailureState(response.statusMessage ?? 'Something went wrong'));
        return;
      }

      genreMovies = response.data?.movies?.whereType<Movies>().toList() ?? [];

      emit(
        SuccessState(carouselMovies: carouselMovies, genreMovies: genreMovies),
      );
    } catch (e) {
      emit(FailureState(e.toString()));
    }
  }
}
