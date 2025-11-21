import 'package:dartz/dartz.dart';
import 'package:news_c16/model/sources/SourcesResponse.dart';

abstract interface class SourcesRepo{
  Future<Either<SourcesResponse,String>> FetchSources(String category);
}