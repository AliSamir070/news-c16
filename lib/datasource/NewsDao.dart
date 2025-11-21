import 'package:dartz/dartz.dart';
import 'package:news_c16/model/articles/ArticlesResponse.dart';

abstract interface class NewsDao{
  Future<Either<ArticlesResponse,String>> FetchArticles(String source);
}