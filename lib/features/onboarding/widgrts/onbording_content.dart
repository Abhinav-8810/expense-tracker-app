
import 'package:expense_tracker/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class OnbordingContent extends StatelessWidget{

  final String image;
  final String title;
  final String subtitle;
  final double height;

  const OnbordingContent(
  {super.key,
  required this.image,
    required this.title,
    required this.subtitle,
    required this.height
  }
      );
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Image.asset(image , height: height,),

          const SizedBox(height: 40),

          Text(title ,
          textAlign: TextAlign.center,
      style: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold ,
      color: appColors.textPrimary,
      height: 1.2,
      ),),

          const SizedBox(height: 20),

          Text(subtitle,

      textAlign: TextAlign.center,
      style: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w400,
      color: appColors.textSecondary,
      height: 1.2,
      ),
          )
        ],

      ),
    );
  }
}