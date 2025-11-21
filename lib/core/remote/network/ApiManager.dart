import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c16/core/resources/AppConstants.dart';
import 'package:news_c16/model/articles/ArticlesResponse.dart';
import 'package:news_c16/model/sources/SourcesResponse.dart';
@singleton
class ApiManager{
  // private constructor
  Dio dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      receiveTimeout: Duration(seconds: 3),
      sendTimeout: Duration(seconds: 3),
      connectTimeout: Duration(seconds: 3)
    )
  );

  Future<SourcesResponse> getSources(String category)async{
    var response = await dio.get("/v2/top-headlines/sources", queryParameters: {
      "apiKey":apiKey,
      "category":category
    });
    SourcesResponse sourcesResponse = SourcesResponse.fromJson(response.data);
    return sourcesResponse;
  }
  
  Future<ArticlesResponse> getArticles(String source)async{
    var response = await dio.get("/v2/everything",queryParameters: {
      "apiKey":apiKey,
      "sources":source
    });
    ArticlesResponse articlesResponse = ArticlesResponse.fromJson(response.data);
    return articlesResponse;
  }
}