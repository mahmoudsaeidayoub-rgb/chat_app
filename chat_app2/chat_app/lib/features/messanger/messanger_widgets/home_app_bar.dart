

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return   Row(
      children: [
        CircleAvatar(
          radius: 30.r,
          backgroundImage:
          Image.network(
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQV3wBShqkSlAoPvONQ_9l1j7ETPuUvhtrqFQ&s"
          ).image,
        ),
        SizedBox(width: 12.w,),
        Expanded(child: Text("Chats",style: TextStyle(fontSize: 20.sp,fontWeight: FontWeight.bold),)),
        CircleAvatar(
          radius: 30.r,
          //backgroundImage: ,
          backgroundColor: Colors.grey.shade300,
          child: Icon(Icons.camera_alt_outlined),
        ),
        SizedBox(width: 12.w,),
        CircleAvatar(
          radius: 30.r,
          //backgroundImage: ,
          backgroundColor: Colors.grey.shade300,
          child: Icon(Icons.edit_calendar_outlined),
        ),

      ],
    );
  }
}
