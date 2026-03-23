import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'messanger_widgets/chat_container.dart';
import 'messanger_widgets/home_app_bar.dart';
import 'messanger_widgets/profile_container.dart';

class MessengerScreen extends StatelessWidget {
  const MessengerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
             HomeAppBar(),
              SizedBox(height: 15.h,),
              TextFormField(
                onTapOutside: (event) {
                  FocusScope.of(context).unfocus();
                  //FocusManager.instance.primaryFocus?.unfocus();
                },
                maxLines: 1,
                // enabledBorder , errorBorder , focusedBorder , focusedErrorBorder
                decoration: InputDecoration(
                  //focusedErrorBorder: ,
                  contentPadding: EdgeInsets.symmetric(horizontal: 10),
                  prefixIcon:Icon( Icons.search),
                    //label or hintText
                    hintStyle: TextStyle(fontSize: 20),
                    hintText: "Search",
                    fillColor: Colors.grey.shade300,
                    filled: true,
                    enabledBorder:OutlineInputBorder(borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,) ,
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
                   borderSide: BorderSide(color: Colors.blue),

                   // borderSide: BorderSide(color: Colors.red,style: )
                    )),
              ),
              SizedBox(height: 15,),
              SizedBox(
                height: 120.h,
                child: ListView.separated(
                  itemCount: 10,
                  separatorBuilder: (context, index) {
                    return SizedBox(width: 10.w,);
                  },
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                 return ProfileContainer();
                },),
              ),

              Expanded(
                child: ListView.separated(itemBuilder: (context, index) =>  ChatContainer()
                    , separatorBuilder: (context, index) => SizedBox(height: 5.h,),
                    itemCount: 20 ,
                scrollDirection: Axis.vertical,),
              )

            ],
          ),
        ),
      ),
    );
  }
}

              // .h height
                // .w weight
                // .r radius
              // .sp size


// onBoarding
//Splash screen
//Authentication