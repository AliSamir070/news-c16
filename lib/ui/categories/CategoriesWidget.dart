import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_c16/core/resources/ColorManager.dart';
import 'package:news_c16/core/resources/StringsManager.dart';
import 'package:news_c16/model/CategoryModel.dart';

import 'CategoryItem.dart';

class CategoriesWidget extends StatelessWidget {
  final void Function(String) onCategoryClick;
  const CategoriesWidget({required this.onCategoryClick});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.all(15),
      child: Column(
        children: [
          Text(StringsManager.welcome,style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.w500,
            color: ColorManager.lightPrimaryColor
          ),),
          SizedBox(height: 16.h,),
          Expanded(
            child: ListView.separated(
                itemBuilder: (context, index) => CategoryItem(
                  onCategoryClick: onCategoryClick,
                  index: index,
                  categoryModel: CategoryModel.categories[index],
                ),
                separatorBuilder: (context, index) => SizedBox(height: 16.h,),
                itemCount: CategoryModel.categories.length
            ),
          )
        ],
      ),
    );
  }
}
