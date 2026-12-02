// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../data/datasource_impl/movies_api_dao_impl.dart' as _i791;
import '../../data/datasource_inter/movies_dao.dart' as _i1060;
import '../../data/reopsitory_impi/movies_repo_impl.dart' as _i65;
import '../../repository/movies_repo_inter.dart' as _i469;
import '../../view_model/cubit/movies_cubit.dart' as _i1045;
import '../remote/api/api_manager.dart' as _i384;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.singleton<_i384.ApiManager>(() => _i384.ApiManager());
    gh.factory<_i1060.MoviesDao>(
      () => _i791.MoviesApiDaoImpl(gh<_i384.ApiManager>()),
    );
    gh.factory<_i469.MoviesRepoInter>(
      () => _i65.MoviesRepoImpl(gh<_i1060.MoviesDao>()),
    );
    gh.factory<_i1045.MoviesCubit>(
      () => _i1045.MoviesCubit(gh<_i469.MoviesRepoInter>()),
    );
    return this;
  }
}
