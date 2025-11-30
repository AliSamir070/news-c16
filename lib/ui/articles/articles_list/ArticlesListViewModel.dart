import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c16/core/remote/network/ApiManager.dart';

import '../../../data/model/articles/Article.dart';
import '../../../repository/NewsRepo.dart';
@injectable
class ArticlesListViewModel extends Cubit<ArticlesListStates>{
  NewsRepo newsRepo;
  @factoryMethod
  ArticlesListViewModel(this.newsRepo):super(ArticlesLoadingState());

  fetchArticles(String source)async{
    emit(ArticlesLoadingState());
    var result = await newsRepo.FetchArticles(source);
    result.fold((response){
      emit(ArticlesSuccessState(response.articles??[]));
    }, (error){
      emit(ArticlesErrorState(error));
    });
   /* try{
      emit(ArticlesLoadingState());
      var response = await ApiManager.getArticles(source);
      if(response.status == "error"){
        emit(ArticlesErrorState(response.message??""));
      }else{
        emit(ArticlesSuccessState(response.articles??[]));
      }
    }catch(e){
      emit(ArticlesErrorState(e.toString()));
    }*/
  }
}

abstract class ArticlesListStates{}
class ArticlesLoadingState extends ArticlesListStates{}
class ArticlesSuccessState extends ArticlesListStates{
  List<Article> articles;
  ArticlesSuccessState(this.articles);
}
class ArticlesErrorState extends ArticlesListStates{
  String error;
  ArticlesErrorState(this.error);
}