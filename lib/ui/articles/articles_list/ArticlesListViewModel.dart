import 'package:flutter/material.dart';
import 'package:news_c16/core/remote/network/ApiManager.dart';
import 'package:news_c16/model/articles/Article.dart';

class ArticlesListViewModel extends ChangeNotifier{
  bool isLoading = false;
  List<Article> articles = [];
  String? errorMessage;
  fetchArticles(String source)async{
    try{
      // handle loading
      isLoading = true;
      notifyListeners();
      var response = await ApiManager.getArticles(source);
      isLoading = false;
      if(response.status=="error"){
        // handle server error
        errorMessage = response.message;
      }else{
        // handle success
        articles = response.articles??[];
      }
      notifyListeners();
    }catch(e){
      isLoading = false;
      errorMessage = e.toString();
      // handle error exception
    }
  }
}