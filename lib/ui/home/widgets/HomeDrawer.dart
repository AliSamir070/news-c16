import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_c16/core/resources/AssetsManager.dart';
import 'package:news_c16/core/resources/ColorManager.dart';
import 'package:news_c16/core/resources/StringsManager.dart';

class HomeDrawer extends StatelessWidget {
  final void Function() gotToHome;
  const HomeDrawer({required this.gotToHome});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: ColorManager.lightPrimaryColor,
      child: Column(
        children: [
          Container(
            alignment: Alignment.center,
            width: double.infinity,
            height: 166.h,
            color: ColorManager.lightSecondaryColor,
            child: Text(StringsManager.appTitle,style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
              color: ColorManager.lightPrimaryColor
            ),),
          ),
          Padding(
            padding: REdgeInsets.all(16),
            child: Column(children: [
              InkWell(
                onTap: (){
                  gotToHome();
                },
                child: Row(children: [
                  SvgPicture.asset(AssetsManager.home),
                  SizedBox(width: 8.w,),
                  Text(StringsManager.goToHome,style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: ColorManager.lightSecondaryColor,
                    fontSize: 20.sp
                  ),)
                ],),
              )
            ],),
          )
        ],
      ),
    );
  }
}
