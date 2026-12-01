import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/DI/di.dart';
import 'package:movie_app/core/app_routes.dart';
import 'package:movie_app/core/remote/api/api_manager.dart';
import 'package:movie_app/data/datasource_impl/movies_api_dao_impl.dart';
import 'package:movie_app/data/reopsitory_impi/movies_repo_impl.dart';
import 'package:movie_app/view_model/cubit/movies_cubit.dart';
import 'package:movie_app/view_model/cubit/movies_states.dart';
import 'package:movie_app/screens/home/tabs/home_tab/widgets/movies_cards.dart';

class MoviesGrid extends StatelessWidget {
  final String genre;
  const MoviesGrid({super.key, required this.genre});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<MoviesCubit>()..getGenreMovies(genre),
      child: BlocBuilder<MoviesCubit, MoviesStates>(
        builder: (context, state) {
          if (state is LoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is FailureState) {
            return Center(child: Text(state.errorMessage));
          }

          if (state is SuccessState) {
            final movies = state.genreMovies;

            if (movies.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            return GridView.builder(
              itemCount: movies.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 20.w,
                mainAxisSpacing: 8.h,
                childAspectRatio: .7,
              ),
              itemBuilder: (context, index) {
                return MoviesCards(
                  movie: movies[index],
                  onTap: () {
                    Navigator.of(context).pushNamed(
                      AppRoutes.movieDetails,
                      arguments: movies[index],
                    );
                  },
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
