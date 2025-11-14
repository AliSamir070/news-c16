import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:news_c16/core/remote/network/ApiManager.dart';
import 'package:news_c16/core/resources/AssetsManager.dart';
import 'package:news_c16/core/resources/ColorManager.dart';
import 'package:news_c16/ui/articles/articles_widget/ArticlesWidget.dart';
import 'package:news_c16/ui/home/widgets/HomeDrawer.dart';

import '../../categories/CategoriesWidget.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? selectedCategory;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ApiManager.getSources("sports");
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: Text(selectedCategory==null?"Home":selectedCategory!,style: TextStyle(
          fontSize: 20.sp,
          color: ColorManager.lightPrimaryColor
        ),),
        actions: [
          IconButton(
              onPressed: (){}, icon:SvgPicture.asset(
            AssetsManager.search,
            height:24.h,
            width: 24.w,
          )
          )
        ],
      ),
      drawer: HomeDrawer(
        gotToHome: (){
          selectedCategory = null;
          Navigator.pop(context);
          setState(() {

          });
        },
      ),
      body: selectedCategory==null
          ?CategoriesWidget(onCategoryClick: onCategoryClick,)
          :ArticlesWidget(category: selectedCategory,),

    );
  }

  onCategoryClick(String newCategory){
    selectedCategory = newCategory;
    setState(() {

    });
    User("Ahmed",20,"M");
  }
}

class User{
  String name;
  int age;
  String gender;

  User(this.name, this.age, this.gender);
}
