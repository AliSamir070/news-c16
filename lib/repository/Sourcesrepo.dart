import 'package:dartz/dartz.dart';

import '../data/model/sources/SourcesResponse.dart';

abstract interface class SourcesRepo{
  Future<Either<SourcesResponse,String>> FetchSources(String category);
}