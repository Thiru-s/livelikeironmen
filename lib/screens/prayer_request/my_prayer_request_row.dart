import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/get_all_my_prayer_request_response.dart';
import 'package:live_like_iron_man_flutter/model/get_all_prayer_comment_response.dart';
import 'package:live_like_iron_man_flutter/screens/prayer_request/add_or_edit_prayer.dart';
import 'package:live_like_iron_man_flutter/screens/prayer_request/prayer_request_bottomsheet_content.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_readmore.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/strings.dart';
import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../utils/shared_preference.dart';

class MyPrayerRequestRow extends StatefulWidget {
  final MyPrayerRequestData data;
  final bool isCommentLoading;
  final void Function()? onCommentIconTapped;

  const MyPrayerRequestRow(
      {super.key, required this.data, required this.onCommentIconTapped,required this.isCommentLoading});

  @override
  State<MyPrayerRequestRow> createState() => _MyPrayerRequestRowState();
}

class _MyPrayerRequestRowState extends State<MyPrayerRequestRow> {
  String firstName = "";
  String lastName = "";
  String profileImageUrl = "";
  List<Comments> commentList = [];

  @override
  void initState() {
    // TODO: implement initState
    getStoredValue();
    super.initState();
  }

  Future<void> getStoredValue() async {
    firstName = PreferenceManager.getStringValue(key: "firstName") ?? '';
    lastName = PreferenceManager.getStringValue(key: "lastname") ?? '';
    profileImageUrl =
        PreferenceManager.getStringValue(key: 'profileImageUrl') ?? "";
    profileImageUrl =
        PreferenceManager.getStringValue(key: 'profileImageUrl') ?? "";
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    return BlocConsumer<LiveLikeIronMenCubit, LiveLikeIronMenState>(
        listener: (context, state) {
          // if(state.status == LiveLikeIronMenStatus.getAllPrayerCommentsSuccess){
          //   GetAllPrayerCommentResponse getAllPrayerCommentResponse =
          //   state.responseData?.response as GetAllPrayerCommentResponse;
          //   commentList.clear();
          //   if (getAllPrayerCommentResponse.data != null && getAllPrayerCommentResponse.data!.isNotEmpty
          //       && getAllPrayerCommentResponse.data!.first.comments!=null &&
          //       getAllPrayerCommentResponse.data!.first.comments!.isNotEmpty
          //   ) {
          //     commentList =  getAllPrayerCommentResponse.data!.first.comments!;
          //     setState(() {});
          //   }
          // }

        },
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UiHelper.verticalSpace(height: 20),
              Row(
                children: [
                  ClipOval(
                      child: cachedImageWidget(
                          image: (data.isAnonmyous != null && data.isAnonmyous!)
                              ? ""
                              : profileImageUrl)),
                  UiHelper.horizontalSpace(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        largeText16(
                            context,
                            (data.isAnonmyous != null && data.isAnonmyous!)
                                ? Strings.anonymous
                                : '$firstName $lastName',
                            fontWeight: FontWeight.w700,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                        // smallText12(
                        //   context, prayerRequestDataList[index].timeStamp??'',
                        //   fontWeight: FontWeight.w500, fontSize: 10,
                        // ),
                      ],
                    ),
                  ),
                  Theme(
                    data: Theme.of(context).copyWith(
                      cardColor: AppColors.whiteColor,
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      splashFactory: NoSplash.splashFactory,
                      popupMenuTheme: const PopupMenuThemeData(elevation: 0),
                    ),
                    child: PopupMenuButton<String>(
                      padding: EdgeInsets.zero,
                      surfaceTintColor: Colors.white,
                      color: Colors.white,
                      shadowColor: Colors.black,
                      elevation: 8.0,
                      offset: const Offset(-15, 30),
                      constraints:
                          const BoxConstraints(minHeight: 53, maxHeight: 103),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10.0),
                        ),
                      ),
                      icon: const Icon(
                        Icons.more_horiz,
                        color: AppColors.whiteColor,
                        size: 28,
                      ),
                      onSelected: (value) async {
                        if (value == "edit") {
                          pushScreen(
                            context,
                            withNavBar: false,
                            screen: AddOrEditPrayer(
                                screenType:
                                    AppConstants.editPrayerRequestScreen,
                                myPrayerRequestData: data),
                            pageTransitionAnimation:
                                PageTransitionAnimation.cupertino,
                          );
                        } else if (value == "delete") {
                          BlocProvider.of<LiveLikeIronMenCubit>(context)
                              .deletePrayerRequest1(data.id.toString())
                              .whenComplete(() {
                            // prayerRequestDataList.removeAt(index);
                            setState(() {});
                          });
                        }
                      },
                      itemBuilder: (BuildContext context) {
                        return <PopupMenuEntry<String>>[
                          PopupMenuItem<String>(
                              value: 'edit',
                              child: Row(
                                children: [
                                  UiHelper.horizontalSpace(width: 8),
                                  customImageAsset(
                                      imagePath: 'assets/images/editblack.png',
                                      height: 14,
                                      width: 14),
                                  UiHelper.horizontalSpace(width: 14),
                                  mediumText14(
                                    context,
                                    "Edit Prayer",
                                    textColor: AppColors.blackColor,
                                  ),
                                ],
                              )),
                          PopupMenuItem<String>(
                            value: 'delete',
                            child: Row(
                              children: [
                                UiHelper.horizontalSpace(width: 8),
                                customImageAsset(
                                    imagePath: 'assets/images/deleteblack.png',
                                    height: 14,
                                    width: 14),
                                UiHelper.horizontalSpace(width: 14),
                                mediumText14(
                                  context,
                                  "Delete Prayer",
                                  textColor: AppColors.blackColor,
                                ),
                              ],
                            ).pOnly(bottom: 11),
                          ),
                        ];
                      },
                    ),
                  ),
                ],
              ).pOnly(left: 16, right: 16),
              UiHelper.verticalSpace(height: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  largeText16(context, data.title.toString(),
                      fontWeight: FontWeight.w700),
                  UiHelper.verticalSpace(height: 8),
                  ExpandableText(
                    text: data.description.toString(),
                    fontSize: 10,
                  ),
                  UiHelper.verticalSpace(height: 8),
                ],
              ).pOnly(left: 16, right: 16),
              UiHelper.verticalSpace(height: 14),
              Container(
                  width: double.infinity,
                  // color: const Color(0xff000000),
                  padding: const EdgeInsets.only(
                      top: 8, left: 18, right: 20, bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyInkWell(
                        onTap: () async {
                          if (data.isPrayed != null && data.isPrayed!) {
                            BlocProvider.of<LiveLikeIronMenCubit>(context)
                                .hitPrayerCall2(data.id.toString(), false)
                                .whenComplete(() {});
                            loader(context);
                          } else {
                            BlocProvider.of<LiveLikeIronMenCubit>(context)
                                .hitPrayerCall2(data.id.toString(), true)
                                .whenComplete(() {});
                            loader(context);
                          }
                        },
                        child: Column(
                          children: [
                            Container(
                              height: 30,
                              width: 30,
                              decoration: BoxDecoration(
                                color: data.isPrayed == true
                                    ? Colors.pink
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(50),
                              ),
                              /*  child: customImageAsset(imagePath: 'assets/images/pray.png',fit: BoxFit.scaleDown, height: 30, width: 30,
                                          color: prayerRequestDataList[index].isPrayed==true?Colors.white:Colors.black,
                                        ),*/
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SvgPicture.asset(
                                  'assets/images/pray.svg',
                                  color: data.isPrayed == true
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ),
                            UiHelper.verticalSpace(height: 1),
                            smallText12(context,
                                "${data.prayerCount.toString()} Prayers",
                                //  "${prayerListData[index]['prayerCount']} Prayers",
                                fontSize: 10),
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 18,
                      ),
                      Column(
                        children: [
                          const SizedBox(
                            height: 6,
                          ),
                          InkWell(
                            onTap: widget.onCommentIconTapped,
                            splashColor: Colors.transparent, // Remove splash color
                            highlightColor: Colors.transparent, // Remove highlight color

                              // await BlocProvider.of<LiveLikeIronMenCubit>(
                              //         context)
                              //     .getAllPrayerComments(
                              //         postId: data.id.toString())
                              //     .whenComplete(() async {
                              //   // if(state.status == LiveLikeIronMenStatus.getAllCommentsSuccess){
                              //   await viewAllCommentsBottomSheet(
                              //       context, data.id.toString(), state);
                              // });
                              // widget.onCommentIconTapped;
                            // },
          ///state.status ==
          //                                     LiveLikeIronMenStatus
          //                                         .getAllPrayerCommentsLoading
                            child:
                                widget.isCommentLoading? const Center(
                                    child: SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(
                                          color: Colors.pink,
                                          strokeWidth: 1.6,
                                        )))
                                : customImageAsset(
                                    imagePath: 'assets/images/comments.png',
                                    height: 23,
                                    width: 23),
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          smallText12(context,
                              '${data.commentCount.toString()} Comment',
                              fontSize: 10),
                        ],
                      ),
                    ],
                  )),
              const Divider(
                thickness: 0.5,
              ),
            ],
          );
        });
  }


}
