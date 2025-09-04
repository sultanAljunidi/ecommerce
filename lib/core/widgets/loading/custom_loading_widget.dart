import 'package:ecommerce/core/theam/app_colors.dart';
import 'package:flutter/material.dart';

class CustomDialogLoadingWidget extends StatelessWidget {
  const CustomDialogLoadingWidget({super.key});
  static void show(BuildContext context) {
    showDialog(context: context, builder: (context) => CustomDialogLoadingWidget());
  }

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircularProgressIndicator(
          color: AppColors.black,
        ),
        SizedBox(height: 20),
        // Text(
        //   'Please wait......',
        //   style: TextStyle(
        //       color: Colors.black,
        //       fontWeight: FontWeight.bold,
        //       fontSize: 25,
        //       shadows: [
        //         Shadow(
        //             offset: Offset(2.0, 2.0),
        //             blurRadius: 4.0,
        //             color: Colors.black),
        //       ]),
        // )
      ],
    ));
  }
}
