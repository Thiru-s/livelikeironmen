

import 'package:flutter/material.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
import 'package:velocity_x/velocity_x.dart';
class DetailedVideos extends StatefulWidget {
  const DetailedVideos({super.key});

  @override
  State<DetailedVideos> createState() => _DetailedVideosState();
}

class _DetailedVideosState extends State<DetailedVideos> {

  final List notificationListData = [
    {"userName": "Joseph","content":"Prayed for you","time":"2min ago","profileImage":"assets/images/user1.png"},
    {"userName": "John Victory","content":"Commented on your prayer.","time":"1 hr ago","profileImage":"assets/images/user2.png"},
    {"userName": "Daniel","content":"Prayed for you","time":"3hr ago","profileImage":"assets/images/user3.png"},
    {"userName": "Admin","content":"Your post has been accepted","time":"5hr ago","profileImage":"assets/images/user4.png"},
    {"userName": "Jensy","content":"Liked your post","time":"8hr ago","profileImage":"assets/images/user2.png"},
    {"userName": "Angeline","content":"Commented on your prayer.","time":"12hr ago","profileImage":"assets/images/user3.png"},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: commonAppBar(context: context, data: "Videos"),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top:14,left: 20,right: 20,),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ListView.builder(
                shrinkWrap: true,
                itemCount: notificationListData.length,
                physics: const NeverScrollableScrollPhysics(),
                scrollDirection: Axis.vertical,
                itemBuilder: (BuildContext context, int index) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      customImageAsset(imagePath: 'assets/images/thumbnail.png',height: 198,width: double.infinity),
                      UiHelper.verticalSpace(height: 2),
                      largeText16(context, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. ',fontWeight: FontWeight.w400,fontSize: 16).pOnly(top: 8),
                      UiHelper.verticalSpace(height: 24),
                    ],
                  );
                },
              ),

            ],
          ),
        ),
      ),
    );
  }
}