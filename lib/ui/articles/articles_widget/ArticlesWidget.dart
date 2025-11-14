import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_c16/core/remote/network/ApiManager.dart';
import 'package:news_c16/core/resources/AppConstants.dart';
import 'package:news_c16/core/resources/ColorManager.dart';
import 'package:news_c16/model/sources/SourcesResponse.dart';
import 'package:provider/provider.dart';

import '../../../model/sources/Source.dart';
import '../articles_list/ArticlesList.dart';
import 'ArticlesViewmodel.dart';

class ArticlesWidget extends StatefulWidget {
  final category;
  const ArticlesWidget({required this.category});

  @override
  State<ArticlesWidget> createState() => _ArticlesWidgetState();
}

class _ArticlesWidgetState extends State<ArticlesWidget> {

  @override
  Widget build(BuildContext context) {

    return ChangeNotifierProvider(
      create: (context) => ArticlesViewModel()..fetchSources(widget.category),
      child: Consumer<ArticlesViewModel>(
        builder: (BuildContext context, viewModel, Widget? child) {
          if(viewModel.isLoading){
            return Center(child: CircularProgressIndicator(),);
          }
          if(viewModel.errorMessage!=null){
            return Column(
              children: [
                Text(viewModel.errorMessage??""),
                ElevatedButton(onPressed: (){
                 viewModel.fetchSources(widget.category);
                }, child: Text("Try Again"))
              ],
            );
          }
          List<Source> sourcesList = viewModel.sources;
          return Padding(
            padding: REdgeInsets.all(16),
            child: DefaultTabController(
              length: sourcesList.length,
              child: Column(
                children: [
                  TabBar(
                      isScrollable: true,
                      dividerHeight: 0,
                      indicatorColor: ColorManager.lightPrimaryColor,
                      indicatorSize: TabBarIndicatorSize.tab,
                      tabAlignment: TabAlignment.center,
                      unselectedLabelStyle:TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                          color: ColorManager.lightPrimaryColor
                      )  ,
                      labelStyle: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16.sp,
                          color: ColorManager.lightPrimaryColor
                      ),
                      tabs: sourcesList.map((source) => Tab(
                        text: source.name,
                      )).toList()
                  ),
                  SizedBox(height: 16.h,),
                  Expanded(
                    child: TabBarView(
                        children:sourcesList.map((source) =>ArticlesList(source:source ,) ).toList()
                    ),
                  )
                ],
              ),
            ),
          );
        },

      ),
    )/*FutureBuilder(
        future: ApiManager.getSources(widget.category),
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            // handle loading case
            return Center(child: CircularProgressIndicator(),);
          }
          if(snapshot.hasError){
            // handle error case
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
          SourcesResponse? sourcesResponse = snapshot.data;
          if(sourcesResponse?.status=="error"){
            return Column(
              children: [
                Text(sourcesResponse?.message??""),
                ElevatedButton(onPressed: (){}, child: Text("Try Again"))
              ],
            );
          }
          List<Source> sourcesList = sourcesResponse?.sources??[];
          return Padding(
            padding: REdgeInsets.all(16),
            child: DefaultTabController(
              length: sourcesList.length,
              child: Column(
                children: [
                  TabBar(
                      isScrollable: true,
                      dividerHeight: 0,
                      indicatorColor: ColorManager.lightPrimaryColor,
                      indicatorSize: TabBarIndicatorSize.tab,
                      tabAlignment: TabAlignment.center,
                      unselectedLabelStyle:TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                          color: ColorManager.lightPrimaryColor
                      )  ,
                      labelStyle: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16.sp,
                          color: ColorManager.lightPrimaryColor
                      ),
                      tabs: sourcesList.map((source) => Tab(
                        text: source.name,
                      )).toList()
                  ),
                  SizedBox(height: 16.h,),
                  Expanded(
                    child: TabBarView(
                        children:sourcesList.map((source) =>ArticlesList(source:source ,) ).toList()
                    ),
                  )
                ],
              ),
            ),
          );
        },
    )*/;
  }
}
