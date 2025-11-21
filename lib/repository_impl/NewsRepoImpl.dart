import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c16/core/remote/network/InternetChecker.dart';
import 'package:news_c16/datasource/NewsDao.dart';
import 'package:news_c16/model/articles/ArticlesResponse.dart';
import 'package:news_c16/repository/NewsRepo.dart';
@Injectable(as: NewsRepo)
class NewsRepoImpl implements NewsRepo{
  NewsDao newsDao;
  @factoryMethod
  NewsRepoImpl(this.newsDao);
  @override
  Future<Either<ArticlesResponse, String>> FetchArticles(String source) async{
    bool isConnected = await InternetChecker.checkConnection();
    if(isConnected){
      return newsDao.FetchArticles(source);
    }else{
      return Right("No Internet Connection");
    }
  }

}