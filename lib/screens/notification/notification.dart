import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/get_all_notification_response.dart';
import 'package:live_like_iron_man_flutter/provider/notification_screen_provider.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/push_notificaiton_service.dart';
import 'package:live_like_iron_man_flutter/utils/strings.dart';
import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:intl/intl.dart';

class NotificationPage extends StatefulWidget {
  // bool isFrom
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  /*final List notificationListData = [
    {
      "userName": "Joseph",
      "content": "Prayed for you",
      "time": "2min ago",
      "profileImage": "assets/images/user1.png"
    },
    {
      "userName": "John Victory",
      "content": "Commented on your prayer.",
      "time": "1 hr ago",
      "profileImage": "assets/images/user2.png"
    },
    {
      "userName": "Daniel",
      "content": "Prayed for you",
      "time": "3hr ago",
      "profileImage": "assets/images/user3.png"
    },
    {
      "userName": "Admin",
      "content": "Your post has been accepted",
      "time": "5hr ago",
      "profileImage": "assets/images/user4.png"
    },
    {
      "userName": "Jensy",
      "content": "Liked your post",
      "time": "8hr ago",
      "profileImage": "assets/images/user2.png"
    },
    {
      "userName": "Angeline",
      "content": "Commented on your prayer.",
      "time": "12hr ago",
      "profileImage": "assets/images/user3.png"
    },
  ];*/

  List<NotificationData> notificationList = [];

  @override
  void initState() {
   // removeBadgeCount(isFromNotificationScreen: true);

    final notificationProvider =
    Provider.of<NotificationScreenProvider>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final notificationProvider =
      Provider.of<NotificationScreenProvider>(context, listen: false);
      notificationProvider.setNotificationStatus(false);
    });
    getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: commonAppBar(context: context, data: "Notification"),
      body: BlocConsumer<LiveLikeIronMenCubit, LiveLikeIronMenState>(
        listener: (context, state) {
          print('state:${state.status}');
          if (state.status == LiveLikeIronMenStatus.getNotificationSuccess) {
            // Loader.hide();
            GetAllNotificationResponse getAllNotificationResponse =
            state.responseData?.response as GetAllNotificationResponse;

            notificationList.clear();
            if(getAllNotificationResponse.data!=null && getAllNotificationResponse.data!.isNotEmpty){
             //notificationList =  getAllNotificationResponse.data!;
              notificationList.addAll(getAllNotificationResponse.data!);
            }
            print('notificationList:$notificationList');
            setState(() {

            });
          }

          if (state.status == LiveLikeIronMenStatus.getNotificationError) {
            // Loader.hide();
            String message = state.errorData?.message ?? state.error ?? "";
            showToast(context: context, message: message);
          }
        },
        builder: (context, state) {

          if (state.status == LiveLikeIronMenStatus.getNotificationLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF0DA9AF)),
            );
          }

          if(state.status == LiveLikeIronMenStatus.getNotificationError){
            return  Center(
              child: largeText16(context, Strings.somethingWentWrong),
            );
          }

          return notificationList.isNotEmpty?SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(
                top: 14,
                left: 20,
                right: 20,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: notificationList.length,
                    physics: const NeverScrollableScrollPhysics(),
                    scrollDirection: Axis.vertical,
                    itemBuilder: (BuildContext context, int index) {

                     final notificationData = notificationList[index];

                      return notificationRow(
                          notificationImage: notificationData.image.toString(),
                          name: notificationData.title.toString(),
                          description: notificationData.description.toString(),
                          time: _getTime(notificationData));
                    },
                  ),
                ],
              ),
            ),
          ):Center(child: largeText16(
              context, state.status == LiveLikeIronMenStatus.getNotificationLoading?"":
          Strings.noNotificationFound, fontSize: 18));
        },
      ),
    );
  }

  void getData() async{

    AppConstants.isInternetConnected().then((value) {
      if (value) {
        BlocProvider.of<LiveLikeIronMenCubit>(context).getAllNotification();
      } else {
        showToast(message: Strings.noInternetConnection);
      }
    });
  }

  Widget notificationRow({required String notificationImage,required String name,required String description,
  required String time}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipOval(
              child: cachedImageWidget(image: notificationImage, height: 60,
                  width: 60),
            ),
        /*    customImageAsset(
                imagePath: 'assets/images/profile.png',///notificationListData[index]['profileImage'],
                height: 60,
                width: 60),*/
            UiHelper.horizontalSpace(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  UiHelper.verticalSpace(height: 4),
                  Flexible(
                      child: largeText16(
                          context,
                           name,///notificationListData[index]['userName'],
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis)),
                  UiHelper.verticalSpace(height: 4),
                  smallText12(context,
                      description,                      ///notificationListData[index]['content'],
                      fontWeight: FontWeight.w400,
                      fontSize: 12),
                ],
              ),
            ),
            smallText12(context,
                 time,                      ///notificationListData[index]['time'],
                fontWeight: FontWeight.w400, fontSize: 10)
                .pOnly(top: 8),
          ],
        ),
        UiHelper.verticalSpace(height: 18),
      ],
    );
  }

  String _getTime(NotificationData data) {
    String timeDifference = "";
    if (data.createdAt != null) {
      print("startTime before converting to local= ${data.createdAt}");
      // var startTime = data.createdAt!;
      // var startTime = data.createdAt!.toLocal();
      var startTime = convertUtcToLocal(data.createdAt!);
      var endTime = DateTime.now();
      print("startTime = $startTime");
      print("endTime = $endTime");

      Duration difference = endTime.difference(startTime);
      if (difference.inMinutes < 1) {
        // timeDifference = "${difference.inSeconds} ${Strings.secondsAgo}";
        timeDifference = Strings.secondsAgo(difference.inSeconds.toString());

        ///seconds ago
      } else if (difference.inHours < 1) {
        timeDifference = Strings.minutesAgo(difference.inMinutes.toString());

        ///${difference.inMinutes} ${Strings.minutesAgo}"

        ///minutes ago
      } else if (difference.inHours <= 24) {
        timeDifference = Strings.hoursAgo(difference.inHours.toString());

        ///"${difference.inHours} ${Strings.hoursAgo}

        ///hours ago
      } else if (difference.inHours > 24 && difference.inDays < 7) {
        timeDifference = Strings.daysAgo(difference.inDays.toString());

        ///"${difference.inDays} ${Strings.daysAgo} "

        ///days ago
      } else if (difference.inDays >= 7) {
        timeDifference = Strings.weeksAgo((difference.inDays ~/ 7).toString());

        ///"${(difference.inDays ~/ 7).toString()} ${Strings.weeksAgo}"

        ///weeks ago
      }

      debugPrint("time difference $difference");
    }
    return timeDifference;
  }

  static DateTime convertUtcToLocal(DateTime utcDateTime) {
    // Create a new DateTime instance in the local time zone.
    final localDateTime = utcDateTime.toLocal();

    // Format the local DateTime to a string in your desired format.
    // final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
    // final localTimeAsString = formatter.format(localDateTime);
    var dateTime =
    DateFormat("yyyy-MM-dd HH:mm:ss").parse(utcDateTime.toString(), true);
    var dateLocal = dateTime.toLocal();
    return dateLocal;
  }

}
