// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;

import '../../data/datasource/NewsDao.dart' as _i4;
import '../../data/datasource/SourcesDao.dart' as _i6;
import '../../data/datasource_impl/news_dao_impl/NewsApiDaoImpl.dart' as _i5;
import '../../data/datasource_impl/sources_dao_impl/SourceApiDaoImpl.dart'
    as _i7;
import '../../data/repository_impl/NewsRepoImpl.dart' as _i9;
import '../../data/repository_impl/SourcesRepoImpl.dart' as _i11;
import '../../repository/NewsRepo.dart' as _i8;
import '../../repository/Sourcesrepo.dart' as _i10;
import '../../ui/articles/articles_list/ArticlesListViewModel.dart' as _i12;
import '../../ui/articles/articles_widget/ArticlesViewModel.dart' as _i13;
import '../remote/network/ApiManager.dart' as _i3;

extension GetItInjectableX on _i1.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i1.GetIt init({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i2.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.singleton<_i3.ApiManager>(() => _i3.ApiManager());
    gh.factory<_i4.NewsDao>(() => _i5.NewsApiDaoImpl(gh<_i3.ApiManager>()));
    gh.factory<_i6.SourcesDao>(
        () => _i7.SourceApiDaoImpl(gh<_i3.ApiManager>()));
    gh.factory<_i8.NewsRepo>(() => _i9.NewsRepoImpl(gh<_i4.NewsDao>()));
    gh.factory<_i10.SourcesRepo>(
        () => _i11.SourcesRepoImpl(gh<_i6.SourcesDao>()));
    gh.factory<_i12.ArticlesListViewModel>(
        () => _i12.ArticlesListViewModel(gh<_i8.NewsRepo>()));
    gh.factory<_i13.ArticlesViewModel>(
        () => _i13.ArticlesViewModel(gh<_i10.SourcesRepo>()));
    return this;
  }
}
