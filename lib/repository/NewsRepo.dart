import 'package:dartz/dartz.dart';

import '../data/model/articles/ArticlesResponse.dart';


abstract interface class NewsRepo{
  Future<Either<ArticlesResponse,String>> FetchArticles(String source);
}