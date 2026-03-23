

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileContainer extends StatelessWidget {
  const ProfileContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: 40.r,
              // backgroundColor: Colors.red,
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                decoration: BoxDecoration(color: Colors.green,
                    border: Border.all(color: Colors.white,width: 5),shape:BoxShape.circle ),
                width: 30.w,
                height: 30.h,
              ),
            )
          ],
        ),
        Text("Name")
      ],
    );
  }
}
