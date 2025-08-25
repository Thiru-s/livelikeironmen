import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/delete_prayer_comment_response.dart';
import 'package:live_like_iron_man_flutter/model/get_all_comment_response.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/constants.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/strings.dart';
import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../model/hit_like_response.dart';
import '../../utils/shared_preference.dart';

class DevotionalCommentBottomSheetContent extends StatefulWidget {
  // final List<PrayerDetail> prayerRequestDataList;
  final List<CommentData> commentList;
  final List<DataD> dataList;
  final String postId;
  final DateTime? selectedDate;
  const DevotionalCommentBottomSheetContent(
      {super.key,
      // required this.prayerRequestDataList,
      required this.commentList,
        required this.dataList,
      required this.postId,
      this.selectedDate});

  @override
  State<DevotionalCommentBottomSheetContent> createState() =>
      _DevotionalCommentBottomSheetContentState();
}

class _DevotionalCommentBottomSheetContentState
    extends State<DevotionalCommentBottomSheetContent> {
  TextEditingController commentController = TextEditingController();
  bool isEditCommentSelected = false;
  bool isLoading = false;
  int seletedIndex = -1;


  String commentId = "";
  String userId = "";
  bool sendCommentsClicked = false;

  @override
  void initState() {
    print("object");
    getStoredValue();
    print("all value in bottom");
    // print(widget.dataList.first.id.toString()??"");
    super.initState();
  }

  Future<void> getStoredValue() async {
    // firstName = PreferenceManager.getStringValue(key: "firstName") ?? '';
    // profileImageUrl = PreferenceManager.getStringValue(key: 'profileImageUrl') ?? "";
    userId = PreferenceManager.getStringValue(key: 'userId') ?? "";
    print("userId = $userId");
  }

  void hitLikeApi(Map<String, dynamic> hitLikeData) {
    AppConstants.isInternetConnected().then((value) async {
      if (value) {
        await BlocProvider.of<LiveLikeIronMenCubit>(context)
            .hitLikeOrUnlike(hitLikeData);
      } else {
        showToast(message: Strings.noInternetConnection);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LiveLikeIronMenCubit, LiveLikeIronMenState>(
        listener: (context, state) {
      if (state.status ==
          LiveLikeIronMenStatus.deleteDevotionalCommentSuccess) {
        print("loginsuccess");
        DeletePrayerCommentResponse deletePrayerCommentResponse =
            state.responseData?.response as DeletePrayerCommentResponse;

        // showToast(

        //     context: context,
        //     message: deletePrayerCommentResponse.message ?? "");
        // // getAllPrayerRequestApi1();
        // BlocProvider.of<LiveLikeIronMenCubit>(context).getAllPrayerRequest1();
      }

      if (state.status == LiveLikeIronMenStatus.deleteDevotionalCommentError) {
        print('error of thr comments');
        print(state.errorData?.message);
        String message = state.errorData?.message ?? state.error ?? "";
        // showToast(context: context, message: message);
      }


      if(state.status == LiveLikeIronMenStatus.hitLikeSuccess){

        setState(() {
          if(widget.commentList[seletedIndex].isLike== true){
            widget.commentList[seletedIndex].isLike = false;
            widget.commentList[seletedIndex].totalLikeCount =
                (widget.commentList[seletedIndex].totalLikeCount ?? 0) - 1;
          }
          else{
            widget.commentList[seletedIndex].isLike = true;
            widget.commentList[seletedIndex].totalLikeCount =
                (widget.commentList[seletedIndex].totalLikeCount ?? 0) + 1;
          }
        });
      }

      ///
    }, builder: (context, state) {
      return Container(
        margin: const EdgeInsets.only(top: 90),
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(25), topRight: Radius.circular(80)),
          color: Colors.white,
        ),
        child: Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              UiHelper.verticalSpace(height: 12),
              Center(
                child: Container(
                  height: 4,
                  width: 32,
                  decoration: const BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                  ),
                ),
              ),
              UiHelper.verticalSpace(height: 12),
              InkWell(
                splashColor: Colors.transparent,
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(),
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: largeText16(context, 'Comments',
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          textColor: AppColors.blackColor),
                    ),
                    InkWell(
                        splashColor: Colors.transparent,
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: const Padding(
                          padding: EdgeInsets.only(right: 36),
                          child: Icon(Icons.close),
                        )
                    )
                  ],
                ),
              ),
              Divider(
                thickness: 0.5,
                color: localIsDarkMode
                    ? AppColors.whiteColor
                    : AppColors.blackColor,
              ),
              UiHelper.verticalSpace(height: 6),
              Expanded(
                child: widget.commentList.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.only(top: 80),
                        child: mediumText14(context, 'No Comments Available',
                            textColor: AppColors.blackColor),
                      )
                    : ListView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        itemCount: widget.commentList.length,
                        itemBuilder: (BuildContext context, int index) {
                          final commentData = widget.commentList[index];
                          String profileUrl = "";
                          if (commentData.userId != null) {
                            if (commentData.userId!.profileUrl != null &&
                                commentData.userId!.profileUrl!.isNotEmpty) {
                              profileUrl = commentData.userId!.profileUrl.toString();
                            }
                          }
                          return Padding(
                            padding: const EdgeInsets.only(left: 20, right: 24),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(
                                  height: 12,
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    commentProfileImageWidget(
                                      image: profileUrl ?? '',
                                    ),
                                    const SizedBox(width: 12,
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(height: 8,),
                                          Row(
                                            children: [
                                              Flexible(
                                                  child: mediumText14(
                                                          context,
                                                          getDisplayName(commentData) ?? '',
                                                          maxLines: 1,
                                                          overflow: TextOverflow.ellipsis,
                                                          fontWeight: FontWeight.w700,
                                                          textColor: AppColors.blackColor)
                                              ),
                                              const SizedBox(width: 8,
                                              ),

                                              smallText12(
                                                  context,
                                                  //   commentData.timestamp!=null?_calculateTime(commentData.timestamp!):"", ///getAllCommentListResponse.data![index].timeAgo ??''
                                                  commentData.timestamp != null
                                                      ? AppConstants.getTime(DateTime.parse(commentData.timestamp!))
                                                      : "",
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w500,
                                                  textColor: AppColors.blackColor
                                              ),
                                              //Image.asset(ImagePath.contentWriterImg,height: 12,width: 12,fit: BoxFit.cover,)
                                            ],
                                          ),
                                          const SizedBox(height: 6,),

                                          mediumText14(
                                              context,
                                              commentData.commentText.toString(),
                                              fontWeight: FontWeight.w400,
                                              textColor: AppColors.blackColor
                                          ),
                                        ],
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Column(
                                          children: [
                                            const SizedBox(height: 10),
                                            GestureDetector(
                                              onTap: () async {
                                                seletedIndex =index;
                                                Map<String, dynamic>
                                                    hitLikeData = {
                                                  "post_id": commentData.id.toString(),
                                                  "action_type": "love",
                                                  "is_loved": false,
                                                  "dev_main_id": (widget.dataList.isNotEmpty == true && widget.dataList.first.id != null)
                                                      ? widget.dataList.first.id!
                                                      : "NO_MAIN_ID",
                                                  "type": "like",
                                                  "comment_id": commentData.id.toString(),
                                                };
                                                print("this is msai data");
                                                print(hitLikeData);
                                                hitLikeApi(hitLikeData);
                                              } ,
                                              child: seletedIndex == index &&
                                                  state.status == LiveLikeIronMenStatus.hitLikeLoading
                                                  ? const SizedBox(
                                                width: 20,
                                                height: 20,
                                                child: CircularProgressIndicator(
                                                  color: Colors.pink,
                                                  strokeWidth: 1.6,
                                                ),
                                              )
                                                  :Icon(
                                                commentData.isLike == true
                                                    ? Icons.favorite
                                                    : Icons.favorite_outline,
                                                color:
                                                commentData.isLike == true
                                                    ? Colors.red
                                                    : Colors.grey,
                                              ),
                                            ),
                                            // const SizedBox(height: 2),
                                            smallText12(
                                                context,
                                                commentData.totalLikeCount.toString(),
                                                fontWeight: FontWeight.w500,
                                                fontSize: 10,
                                                textColor: AppColors.blackColor
                                            ),
                                          ],
                                        ),
                                        // SizedBox(height: 8,),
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
                                            constraints: const BoxConstraints(minHeight: 53, maxHeight: 150),
                                            shape: const RoundedRectangleBorder(
                                              borderRadius: BorderRadius.all(Radius.circular(10.0)),
                                            ),
                                            icon: const Icon(
                                              Icons.more_vert_rounded,
                                              color: AppColors.blackColor,
                                              size: 28,
                                            ),
                                            onSelected: (value) async {
                                              if (value == "report") {
                                                // Ensure commentId is set correctly
                                                isEditCommentSelected = false;
                                                commentId = commentData.id.toString();
                                                setState(() {});

                                                // Check internet before reporting
                                                if (await isInternetConnected()) {
                                                  BlocProvider.of<LiveLikeIronMenCubit>(context)
                                                      .reportComment(
                                                          postId: widget.postId,
                                                          commentId: commentData
                                                              .id
                                                              .toString());
                                                } else {
                                                  showToast(message: Strings.noInternetConnection);
                                                }
                                              } else if (value == "edit") {
                                                // Ensure commentController has the correct text
                                                commentController.text = commentData.commentText ?? "";
                                                isEditCommentSelected = true;
                                                commentId = commentData.id.toString();
                                                setState(() {});

                                                if (await isInternetConnected()) {
                                                  if (commentController
                                                      .text.isNotEmpty) {
                                                    Map<String, dynamic>
                                                        editCommentData = {
                                                      "post_id": widget.postId, // Fixed the post_id assignment
                                                      "comment_id": commentData.id.toString(),
                                                      "comment_text": commentController.text,
                                                    };

                                                    BlocProvider.of<LiveLikeIronMenCubit>(context).editPrayerRequestComment(editCommentData);
                                                  } else {
                                                    showToast(message: "Please enter text for the comment.");
                                                  }
                                                } else {
                                                  showToast(message: Strings.noInternetConnection);
                                                }
                                              } else if (value == "delete") {
                                                isEditCommentSelected = false;
                                                commentId = "";
                                                setState(() {});

                                                Map<String, dynamic>
                                                    deleteCommentData = {
                                                  "admin_post_id": widget.postId,
                                                  "comment_id": commentData.id.toString(),
                                                };
                                                print("postid");
                                                print(widget.postId);
                                                print(commentData.id.toString());

                                                BlocProvider.of<LiveLikeIronMenCubit>(context).deleteDevotionComment(deleteCommentData)
                                                    .whenComplete(() {getDailyDevotional1(
                                                      selectedDate: widget.selectedDate);
                                                  Navigator.of(context).pop();
                                                });
                                              }
                                            },
                                            itemBuilder:
                                                (BuildContext context) {
                                              return <PopupMenuEntry<String>>[
                                                // Show "Report Comment" if the comment belongs to another user
                                                if (commentData.userId != null &&
                                                    userId != commentData.userId!.id.toString())
                                                  PopupMenuItem<String>(
                                                    value: 'report', // Changed from "Option1" to a meaningful value
                                                    child: Row(
                                                      children: [
                                                        UiHelper.horizontalSpace(width: 8),
                                                        customImageAsset(
                                                            imagePath: 'assets/images/report.png',
                                                            height: 14,
                                                            width: 14),
                                                        UiHelper.horizontalSpace(width: 14),
                                                        mediumText14(context, "Report Comment",
                                                            textColor: AppColors.blackColor),
                                                      ],
                                                    ),
                                                  ),

                                                // Show "Edit Comment" if the comment belongs to the current user
                                                if (commentData.userId != null && userId == commentData.userId!.id.toString())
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
                                                        mediumText14(context, "Edit Comment", textColor: AppColors.blackColor),
                                                      ],
                                                    ),
                                                  ),

                                                // Show "Delete Comment" if the comment belongs to the current user
                                                if (commentData.userId != null && userId == commentData.userId!.id.toString())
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
                                                        mediumText14(context, "Delete Comment", textColor: AppColors.blackColor),
                                                      ],
                                                    ).pOnly(bottom: 11),
                                                  ),
                                              ];
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 12,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
              UiHelper.verticalSpace(height: 18),
              Container(
                constraints:
                    const BoxConstraints(maxHeight: 120, minHeight: 120),
                // height: 180,
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding:
                      //   const EdgeInsets.only(left: 20, right: 24, bottom: 65),
                      const EdgeInsets.only(left: 20, right: 24, bottom: 45),
                  child: TextFormField(
                    controller: commentController,
                    keyboardType: TextInputType.multiline,
                    textCapitalization: TextCapitalization.sentences,
                    maxLines: null,
                    // Allow unlimited lines
                    decoration: InputDecoration(
                      hintText: 'Type your message...',
                      border: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.black),
                        borderRadius: BorderRadius.circular(35.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.black),
                        borderRadius: BorderRadius.circular(35.0),
                      ),
                      suffixIcon: IconButton(
                        icon: (state.status == LiveLikeIronMenStatus.addCommentLoading ||
                                state.status == LiveLikeIronMenStatus.editDevotionalCommentLoading)
                            ? const SizedBox(
                                height: 15.0,
                                width: 15,
                                child: CircularProgressIndicator(
                                  color: Color(0xffFF0235),
                                  strokeWidth: 2,
                                ))
                            : const Icon(Icons.send),
                        onPressed: () {
                          FocusScope.of(context).requestFocus(FocusNode());
                          String message = commentController.text;

                          print('Sending message: $message');
                          if (commentController.text.isNotEmpty) {
                            if (isEditCommentSelected) {
                              isInternetConnected().then((value) {
                                if (commentController.text.isNotEmpty) {
                                  Map<String, dynamic> editCommentData = {
                                    "admin_post_id": widget.postId,
                                    "comment_id": commentId,
                                    "comment_text": commentController.text
                                  };
                                  if (value) {
                                    BlocProvider.of<LiveLikeIronMenCubit>(
                                            context)
                                        .editDevotionComment(editCommentData)
                                        .whenComplete(() {
                                      Navigator.of(context).pop();
                                    });
                                  } else {
                                    showToast(
                                        message: Strings.noInternetConnection);
                                  }
                                } else {
                                  // showToast(message: Strings.pleaseEnterTextFor)
                                }
                              });
                            } else {
                              setState(() {
                                sendCommentsClicked = true;
                              });
                              if (sendCommentsClicked) {
                                // Map<String, String> postCommentDetails = {
                                //   "post_id": postId,
                                //   "comment": message
                                // };
                                Map<String, String> postCommentDetails = {
                                  "post_id": widget.postId,
                                  "type": "comment",
                                  "comment_text": commentController.text.toString()

                                  ///"My Hero Will Be here !! "
                                };
                                AppConstants.isInternetConnected().then(
                                  (value) {
                                    if (value) {
                                      if (state.status == LiveLikeIronMenStatus.addCommentLoading) {
                                      } else {
                                        BlocProvider.of<LiveLikeIronMenCubit>(context)
                                            .postComment(postCommentDetails)
                                            .whenComplete(() {
                                          commentController.text = "";
                                          // getAllPostData[postIndex].commentCount =
                                          // (getAllPostData[postIndex]
                                          //     .commentCount! +
                                          //     1);
                                          // BlocProvider.of<LiveLikeIronMenCubit>(context).postComment(postCommentDetails);
                                          Navigator.pop(context);
                                        });
                                      }
                                    } else {
                                      UiHelper.toastMessage(
                                          Strings.noInternetConnection);
                                    }
                                  },
                                );
                              }
                            }
                          } else {
                            UiHelper.toastMessage('Please type any message');
                          }
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  String getDisplayName(CommentData commentData) {
    String displayName = "";

    if (commentData.userId != null &&
        commentData.userId!.firstName != null &&
        commentData.userId!.firstName!.isNotEmpty) {
      displayName = commentData.userId!.firstName!.toString();
    }
    return displayName;
  }

  String _calculateTime(DateTime dataTime) {
    String time = "";
    if (dataTime != null) {
      // Get current time
      DateTime now = DateTime.now();

      // Calculate the difference
      Duration difference = now.difference(dataTime);

      // Extract hours and minutes
      int hoursAgo = difference.inHours;
      int minutesAgo = difference.inMinutes % 60;
      if (hoursAgo < 0 || hoursAgo == 0) {
        time = "$minutesAgo minutes ago";
      } else if (hoursAgo > 0) {
        time = "$hoursAgo hrs ago";
      }
      // time = 'Difference: $hoursAgo hrs and $minutesAgo minutes ago';
    }

    return time;
  }

  Future<void> getDailyDevotional1({DateTime? selectedDate}) async {
    AppConstants.isInternetConnected().then((value) {
      if (value) {
        if (selectedDate != null) {
          String formattedDate = DateFormat('dd-MM-yyyy').format(selectedDate);
          BlocProvider.of<LiveLikeIronMenCubit>(context)
              .getDailyDevotional1(date: formattedDate);
        } else {
          BlocProvider.of<LiveLikeIronMenCubit>(context).getDailyDevotional1();
        }
      } else {
        showToast(message: Strings.noInternetConnection);
      }
    });
  }
}
