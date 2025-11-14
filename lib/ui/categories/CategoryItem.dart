import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_c16/core/resources/AssetsManager.dart';
import 'package:news_c16/core/resources/ColorManager.dart';
import 'package:news_c16/core/resources/StringsManager.dart';
import 'package:news_c16/model/CategoryModel.dart';

class CategoryItem extends StatelessWidget {
  final int index;
  final CategoryModel categoryModel;
  final void Function(String) onCategoryClick;
  const CategoryItem({required this.index,required this.categoryModel,required this.onCategoryClick});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: index.isEven?TextDirection.ltr: TextDirection.rtl,
      child: Container(
        height: 198.h,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: ColorManager.lightPrimaryColor,
          borderRadius: BorderRadius.circular(24.r)
        ),
        child: Row(
          children: [
            Image.asset(categoryModel.imagePath,height: 198.h,
              width: 180.w,
              fit: BoxFit.fill,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(categoryModel.title,style: TextStyle(
                  color: ColorManager.lightSecondaryColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 24.sp
                ),),
                InkWell(
                  onTap: (){
                    onCategoryClick(categoryModel.title);
                  },
                  child: Container(
                    padding: REdgeInsetsDirectional.only(start: 16),
                    decoration: BoxDecoration(
                      color: ColorManager.lightSecondaryColor.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(84.r)
                    ),
                    child: Row(
                      children: [
                        Text(StringsManager.viewAll,style: TextStyle(
                            color: ColorManager.lightPrimaryColor,
                            fontWeight: FontWeight.w500,
                            fontSize: 24.sp
                        ),),
                        SizedBox(width: 10.w,),
                        CircleAvatar(
                          radius:27.r ,
                          backgroundColor: ColorManager.lightSecondaryColor,
                          child: SvgPicture.asset(AssetsManager.arrow,matchTextDirection: true,),
                        )
                      ],
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
