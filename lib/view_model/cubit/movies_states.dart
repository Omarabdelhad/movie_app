import 'package:movie_app/screens/home/models/movies_model.dart';

abstract class MoviesStates {}


class LoadingState extends MoviesStates {}

class SuccessState extends MoviesStates {
  final List<Movies> carouselMovies;
  final List<Movies> genreMovies;
   SuccessState( { required this.carouselMovies,required this.genreMovies});
}

class FailureState extends MoviesStates {
    final String errorMessage;
   FailureState(this.errorMessage);

}
