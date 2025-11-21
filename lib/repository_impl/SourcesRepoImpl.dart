import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c16/core/remote/network/InternetChecker.dart';
import 'package:news_c16/datasource/SourcesDao.dart';
import 'package:news_c16/datasource_impl/sources_dao_impl/SourceApiDaoImpl.dart';
import 'package:news_c16/model/sources/SourcesResponse.dart';
import 'package:news_c16/repository/Sourcesrepo.dart';
@Injectable(as: SourcesRepo)
class SourcesRepoImpl implements SourcesRepo{
  SourcesDao sourcesDao;
  @factoryMethod
  SourcesRepoImpl(this.sourcesDao); // SourceApiDaoImpl()
  @override
  Future<Either<SourcesResponse, String>> FetchSources(String category) async{
    bool isConnected = await InternetChecker.checkConnection();
    if(isConnected){
      return sourcesDao.FetchSources(category);
    }else{
      return Right('No Internet Connection');
    }
  }

}