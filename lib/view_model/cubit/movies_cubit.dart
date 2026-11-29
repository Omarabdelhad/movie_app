import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/remote/api/api_manager.dart';
import 'package:movie_app/view_model/cubit/movies_states.dart';
import 'package:movie_app/screens/home/models/movies_model.dart';

class MoviesCubit extends Cubit<MoviesStates> {
  MoviesCubit() : super(LoadingState());

  List<Movies> carouselMovies = [];
  List<Movies> genreMovies = [];

  String selectedGenre = 'Action';

  Future<void> getCarouselMovies() async {
    try {
      final response = await ApiManager.getMovies(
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
      final response = await ApiManager.getMovies(genre: genre, limit: 40);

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
