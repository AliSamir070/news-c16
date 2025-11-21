import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_c16/core/remote/network/ApiManager.dart';

import '../../../model/articles/Article.dart';

class ArticlesListViewModel extends Cubit<ArticlesListStates>{
  ArticlesListViewModel():super(ArticlesLoadingState());

  fetchArticles(String source)async{
    try{
      emit(ArticlesLoadingState());
      var response = await ApiManager.getArticles(source);
      if(response.status == "error"){
        emit(ArticlesErrorState(response.message??""));
      }else{
        emit(ArticlesSuccessState(response.articles??[]));
      }
    }catch(e){
      emit(ArticlesErrorState(e.toString()));
    }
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