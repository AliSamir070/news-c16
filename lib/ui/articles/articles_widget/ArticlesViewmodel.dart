import 'package:flutter/material.dart';
import 'package:news_c16/core/remote/network/ApiManager.dart';
import 'package:news_c16/model/sources/Source.dart';

class ArticlesViewModel extends ChangeNotifier{
  String? errorMessage;
  List<Source> sources = [];
  bool isLoading = false;
  fetchSources(String category)async{
    try{
      isLoading = true;
      notifyListeners();
      var sourcesResponse = await ApiManager.getSources(category);
      isLoading = false;
      if(sourcesResponse.status=='error'){
        // handling server error
        errorMessage = sourcesResponse.message??"";
      }else{
        // handle success
        sources = sourcesResponse.sources??[];
      }
      notifyListeners();
    }catch(e){
      // handle exception error
      isLoading = false;
      errorMessage = e.toString();
      notifyListeners();
    }
  }
}