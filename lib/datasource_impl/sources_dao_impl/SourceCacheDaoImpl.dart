import 'package:dartz/dartz.dart';
import 'package:news_c16/model/sources/SourcesResponse.dart';

import '../../datasource/SourcesDao.dart';

class SourceCacheDaoImpl implements SourcesDao{
  @override
  Future<Either<SourcesResponse,String>> FetchSources(String category) {
    // TODO: implement FetchSources
    throw UnimplementedError();
  }

}