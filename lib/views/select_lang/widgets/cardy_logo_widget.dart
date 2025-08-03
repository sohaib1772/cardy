import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CardyLogoWidget extends StatelessWidget {
  const CardyLogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      
      child: Row(
        children: [
          SizedBox(width: 20.w),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/images/firework2.png").animate(
                delay: Duration(milliseconds: 500),
      
              ).fade().scale(
                curve: Curves.bounceInOut,
              ),
              SizedBox(height: 120.h),
            ],
          ),
          SizedBox(width: 20.w),
          Image.asset("assets/images/logo.png").animate(
            ).fade().slideY(
      
            ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  SizedBox(width: 20.w),
                  Image.asset("assets/images/firework1.png").animate(
                    delay: Duration(milliseconds: 800),
                    
                  ).fade().scale(
                    curve: Curves.bounceInOut,
                  ),
                ],
              ),
              SizedBox(height:160.h),
              Row(
                children: [
                  Image.asset("assets/images/firework2.png", height: 30.h, width: 30.w).animate(
                    delay: Duration(milliseconds: 1000),
                  ).fade().scale(curve: Curves.bounceInOut,),
                  SizedBox(width: 20.w),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}