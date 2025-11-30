import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_c16/core/resources/ColorManager.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../../data/model/articles/Article.dart';
class ArticleItem extends StatelessWidget {
  final Article article;
  const ArticleItem({required this.article});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: ColorManager.lightPrimaryColor)
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: CachedNetworkImage(
              imageUrl: article.urlToImage??"",
              height: 220.h,
              width: double.infinity,
              placeholder: (context, url) =>Center(child: CircularProgressIndicator(),) ,
              errorWidget:(context, url, error) =>Center(child: Icon(
                Icons.error,
                size: 30.sp,
              ),) ,
            ),
          ),
          SizedBox(height: 10.h,),
          Text(article.title??"",style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            color: ColorManager.lightPrimaryColor
          ),),
          SizedBox(height: 10.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            Text("By : ${article.author}",style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: ColorManager.greyColor
            ),),
            Text(timeago.format(DateTime.parse(article.publishedAt??"")),style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: ColorManager.greyColor
            )),
          ],)
        ],
      ),
    );
  }
}
