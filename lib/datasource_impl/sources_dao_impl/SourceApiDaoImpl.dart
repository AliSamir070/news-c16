import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c16/core/remote/network/ApiManager.dart';
import 'package:news_c16/datasource/SourcesDao.dart';
import 'package:news_c16/model/sources/SourcesResponse.dart';
@Injectable(as: SourcesDao)
class SourceApiDaoImpl implements SourcesDao{
  ApiManager apiManager;
  @factoryMethod
  SourceApiDaoImpl(this.apiManager); //constructor injection
  @override
  Future<Either<SourcesResponse,String>> FetchSources(String category) async{
    try{
      var response = await apiManager.getSources(category);
      if(response.status=="error"){
        return Right(response.message!);
      }else{
        return Left(response);
      }
    }catch(e){
        return Right(e.toString());
    }
  }

}