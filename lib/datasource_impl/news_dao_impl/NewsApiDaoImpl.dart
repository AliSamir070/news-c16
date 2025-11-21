import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c16/core/remote/network/ApiManager.dart';
import 'package:news_c16/datasource/NewsDao.dart';
import 'package:news_c16/model/articles/ArticlesResponse.dart';
@Injectable(as: NewsDao)
class NewsApiDaoImpl implements NewsDao{
  ApiManager apiManager;
  @factoryMethod
  NewsApiDaoImpl(this.apiManager);
  @override
  Future<Either<ArticlesResponse, String>> FetchArticles(String source) async{
    try{
      var response = await apiManager.getArticles(source);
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