
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatContainer extends StatelessWidget {
  const ChatContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
        children: [
                    CircleAvatar(
                      radius: 40.r,
                      backgroundImage: Image.network(

                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRQ-jZipQfO--egh9vJzOBWiHDvxtkk-yDGJA&s"

                      ).image,
                    ),
                    SizedBox(width: 20.w,),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("First Name",style: TextStyle(fontSize: 20.sp),),
                          Text("last message",style: TextStyle(fontSize: 14.sp,color: Colors.grey)),
                        ],
                      ),
                    ),
                    Container(
                      width: 20.w,
                      height: 20.h,
                      decoration: BoxDecoration(shape: BoxShape.circle,
                          border: Border.all(width: 3.w)),
                      child: Icon(Icons.check),
                    ),
                  ]);
  }
}
