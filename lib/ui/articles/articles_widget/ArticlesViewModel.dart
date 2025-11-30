import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c16/core/remote/network/ApiManager.dart';
import 'package:news_c16/repository/Sourcesrepo.dart';

import '../../../data/model/sources/Source.dart';

@injectable
class ArticlesViewModel extends Cubit<ArticlesStates>{
  @factoryMethod
  ArticlesViewModel(this.sourcesRepo):super(ArticlesLoadingState()); //SourcesRepoImpl()
  SourcesRepo sourcesRepo;
  fetchSources(String category)async{
    emit(ArticlesLoadingState());
    var result = await sourcesRepo.FetchSources(category);
    result.fold((response){
      emit(ArticlesSuccessState(response?.sources??[]));
    }, (error){
      emit(ArticlesErrorState(error));
    });
    /*try{
      // handle loading
      emit(ArticlesLoadingState());
      var response = await ApiManager.getSources(category);
      if(response.status=="error"){
        // handle server error
        emit(ArticlesErrorState(response.message??""));
      }else{
        // handle succces sources list
        emit(ArticlesSuccessState(response.sources??[]));
      }
    }catch(e){
      // handle exception error
      emit(ArticlesErrorState(e.toString()));
    }*/
  }
}

abstract class ArticlesStates{}
class ArticlesLoadingState extends ArticlesStates{}
class ArticlesSuccessState extends ArticlesStates{
  List<Source> sources;
  ArticlesSuccessState(this.sources);
}
class ArticlesErrorState extends ArticlesStates{
  String error;
  ArticlesErrorState(this.error);
}