import 'package:dartz/dartz.dart';

import '../../datasource/SourcesDao.dart';
import '../../model/sources/SourcesResponse.dart';

class SourceCacheDaoImpl implements SourcesDao{
  @override
  Future<Either<SourcesResponse,String>> FetchSources(String category) {
    // TODO: implement FetchSources
    throw UnimplementedError();
  }

}