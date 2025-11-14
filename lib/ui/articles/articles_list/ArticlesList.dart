import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_c16/core/remote/network/ApiManager.dart';
import 'package:news_c16/model/articles/ArticlesResponse.dart';
import 'package:news_c16/ui/articles/ArticleItem.dart';
import 'package:news_c16/ui/articles/articles_list/ArticlesListViewModel.dart';
import 'package:provider/provider.dart';

import '../../../model/articles/Article.dart';
import '../../../model/sources/Source.dart';

class ArticlesList extends StatefulWidget {
  final Source source;
  const ArticlesList({required this.source});

  @override
  State<ArticlesList> createState() => _ArticlesListState();
}

class _ArticlesListState extends State<ArticlesList> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (context) => ArticlesListViewModel()..fetchArticles(widget.source.id!),
        child: Consumer<ArticlesListViewModel>(
            builder: (context, viewModel, child) {
              if(viewModel.isLoading){
                return Center(child: CircularProgressIndicator(),);
              }
              if(viewModel.errorMessage != null){
                return Column(
                  children: [
                    Text(viewModel.errorMessage!),
                    ElevatedButton(onPressed: (){
                      viewModel.fetchArticles(widget.source.id!);
                    }, child: Text("Try Again"))
                  ],
                );
              }
              List<Article> articlesList = viewModel.articles;
              return ListView.separated(
                  itemBuilder: (context, index) => ArticleItem(
                    article: articlesList[index],
                  ),
                  separatorBuilder: (context, index) => SizedBox(height: 16.h,),
                  itemCount: articlesList.length
              );
            },),
    )/*FutureBuilder(
        future: ApiManager.getArticles(widget.source.id!),
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return Center(child: CircularProgressIndicator(),);
          }
          if(snapshot.hasError){
            return Column(
              children: [
                Text(snapshot.error.toString()),
                ElevatedButton(onPressed: (){
                  setState(() {

                  });
                }, child: Text("Try Again"))
              ],
            );
          }
          ArticlesResponse? articlesResponse = snapshot.data;
          if(articlesResponse?.status=="error"){
            return Column(
              children: [
                Text(articlesResponse?.message??""),
                ElevatedButton(onPressed: (){
                  setState(() {

                  });
                }, child: Text("Try Again"))
              ],
            );
          }
          List<Article> articlesList = articlesResponse?.articles??[];
          return ListView.separated(
              itemBuilder: (context, index) => ArticleItem(
                article: articlesList[index],
              ),
              separatorBuilder: (context, index) => SizedBox(height: 16.h,),
              itemCount: articlesList.length
          );
        },
    )*/;
  }
}
