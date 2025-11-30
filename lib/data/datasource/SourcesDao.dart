import 'package:dartz/dartz.dart';

import '../model/sources/SourcesResponse.dart';

abstract interface class SourcesDao{
  Future<Either<SourcesResponse,String>> FetchSources(String category);
}