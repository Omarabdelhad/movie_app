import 'dart:math';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/DI/di.dart';
import 'package:movie_app/core/app_assets.dart';
import 'package:movie_app/core/app_colors.dart';
import 'package:movie_app/core/app_constant.dart';
import 'package:movie_app/core/app_routes.dart';
import 'package:movie_app/core/remote/api/api_manager.dart';
import 'package:movie_app/data/datasource_impl/movies_api_dao_impl.dart';
import 'package:movie_app/data/reopsitory_impi/movies_repo_impl.dart';
import 'package:movie_app/screens/home/tabs/home_tab/widgets/movies_cards.dart';
import 'package:movie_app/view_model/cubit/movies_cubit.dart';
import 'package:movie_app/view_model/cubit/movies_states.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  late final String genre;
  int currentIndexPage = 0;
  @override
  void initState() {
    super.initState();
    genre = AppConstant.genres[Random().nextInt(AppConstant.genres.length)];
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<MoviesCubit>()
        ..getCarouselMovies()
        ..getGenreMovies(genre),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.7,
              width: double.infinity,

              child: Stack(
                children: [
                  Positioned(
                    child: BlocBuilder<MoviesCubit, MoviesStates>(
                      builder: (context, state) {
                        if (state is SuccessState &&
                            state.carouselMovies.isNotEmpty) {
                          final movies = state.carouselMovies;

                          final movie =
                              movies[currentIndexPage.clamp(
                                0,
                                movies.length - 1,
                              )];

                          return AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            child: Image.network(
                              movie.backgroundImage ?? '',
                              key: ValueKey(currentIndexPage),
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: double.infinity,
                            ),
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                  ),

                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColors.blackColor.withValues(alpha: 0.6),
                            AppColors.blackColor,
                          ],
                        ),
                      ),
                    ),
                  ),

                  Align(
                    alignment: Alignment.topCenter,

                    child: Image.asset(AppAssets.availableNow),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: BlocBuilder<MoviesCubit, MoviesStates>(
                      builder: (context, state) {
                        if (state is LoadingState) {
                          return Center(child: CircularProgressIndicator());
                        }
                        if (state is FailureState) {
                          return Center(child: Text(state.errorMessage));
                        }
                        if (state is SuccessState) {
                          final movies = state.carouselMovies;

                          if (movies.isEmpty) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          return CarouselSlider.builder(
                            itemBuilder: (context, index, realIndex) {
                              return MoviesCards(
                                movie: movies[index],
                                onTap: () {
                                  Navigator.of(
                                    context,
                                  ).pushNamed(AppRoutes.movieDetails);
                                },
                              );
                            },
                            options: CarouselOptions(
                              height: 351.h,
                              viewportFraction: 0.55,
                              enlargeCenterPage: true,

                              enlargeFactor: .3,
                              onPageChanged: (index, reason) {
                                setState(() {
                                  currentIndexPage = index;
                                });
                              },
                            ),
                            itemCount: movies.length,
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,

                    child: Image.asset(AppAssets.watchNow),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(genre, style: Theme.of(context).textTheme.titleSmall),
                  Row(
                    children: [
                      Text(
                        'See More',
                        style: Theme.of(
                          context,
                        ).textTheme.displaySmall?.copyWith(fontSize: 16),
                      ),
                      SizedBox(width: 6.w),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: AppColors.yellowColor,
                        size: 15,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 220.h,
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
                    return ListView.separated(
                      padding: EdgeInsetsDirectional.only(start: 16.w),
                      scrollDirection: .horizontal,
                      itemCount: movies.length,
                      itemBuilder: (context, index) {
                        return SizedBox(
                          width: 190.w,
                          child: MoviesCards(
                            movie: movies[index],
                            onTap: () {
                              Navigator.of(context).pushNamed(
                                AppRoutes.movieDetails,
                                arguments: movies[index],
                              );
                            },
                          ),
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return SizedBox(width: 16.w);
                      },
                    );
                  }
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
