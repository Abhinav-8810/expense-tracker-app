
import 'package:expense_tracker/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget{
  final String title;
  final VoidCallback onTap;
  final double? width;

  const CustomButton({super.key,
  required this.title,
    required this.onTap,
    required this.width
  });


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width?? 140,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: appColors.primary,
          minimumSize: const Size(120, 55),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)
          )
        ),
          onPressed: onTap,
          child: Text(title , style: TextStyle(
              fontSize: 17 ,
              fontWeight: FontWeight.w600 ,
              color: Colors.white
          ),)
      ),
    );
  }

}