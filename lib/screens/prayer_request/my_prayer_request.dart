import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/add_prayer_comment_response.dart';
import 'package:live_like_iron_man_flutter/model/delete_prayer_response.dart';
import 'package:live_like_iron_man_flutter/model/get_all_my_prayer_request_response.dart';
import 'package:live_like_iron_man_flutter/model/get_all_prayer_comment_response.dart';
import 'package:live_like_iron_man_flutter/screens/prayer_request/add_or_edit_prayer.dart';
import 'package:live_like_iron_man_flutter/screens/prayer_request/my_prayer_request_row.dart';
import 'package:live_like_iron_man_flutter/screens/prayer_request/prayer_request_bottomsheet_content.dart';
import 'package:live_like_iron_man_flutter/screens/welcome/welcome.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/constants.dart';
import 'package:live_like_iron_man_flutter/utils/custom_drawer.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/shared_preference.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:flutter_overlay_loader/flutter_overlay_loader.dart';

class MyPrayerRequest extends StatefulWidget {
  const MyPrayerRequest({super.key});

  @override
  State<MyPrayerRequest> createState() => _MyPrayerRequestState();
}

class _MyPrayerRequestState extends State<MyPrayerRequest> {
//  Future<void>? _launched;

  String firstName = "";
  String lastName = "";
  String profileImageUrl ="";
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  bool isLoading = false;
  int selectedIndex = -1;

  List<MyPrayerRequestData> prayerRequestDataList = [];
  List<Comments> commentList = [];

  @override
  void initState() {
    getStoredValue();
    isInternetConnected().then((value) {
      if (value = true) {
        BlocProvider.of<LiveLikeIronMenCubit>(context).getAllMyPrayerRequest();
      } else {
        showToast(message: notConnected);
      }
    });
    super.initState();
  }

  Future<void> getStoredValue() async {
    firstName = PreferenceManager.getStringValue(key: "firstName") ?? '';
    lastName = PreferenceManager.getStringValue(key: "lastname") ?? '';
    profileImageUrl = PreferenceManager.getStringValue(key: 'profileImageUrl') ?? "";
    profileImageUrl = PreferenceManager.getStringValue(key: 'profileImageUrl') ?? "";
  }

  Future<void> getAllPrayerRequestApi1() async {
    BlocProvider.of<LiveLikeIronMenCubit>(context).getAllMyPrayerRequest1();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: commonAppBar(
        context: context,
        data: "My Prayer Request",
        actions: [
          MyInkWell(
            onTap: ()async{
              pushScreen(context, withNavBar: false,
                screen:  const AddOrEditPrayer(),
                pageTransitionAnimation: PageTransitionAnimation.cupertino,
              );
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Image.asset(
                "assets/images/add.png",
                height: 30,
                width: 30,
              ),
            ),
          ),
        ],
      ),
      drawer:  const CustomDrawer(),
      body: BlocConsumer<LiveLikeIronMenCubit, LiveLikeIronMenState>(
          listener: (context, state) {
            if (state.status == LiveLikeIronMenStatus.getAllPrayerCommentsSuccess) {
              GetAllPrayerCommentResponse getAllPrayerCommentResponse =
              state.responseData?.response as GetAllPrayerCommentResponse;

              commentList.clear();

              if (getAllPrayerCommentResponse.data != null &&
                  getAllPrayerCommentResponse.data!.isNotEmpty) {
                // Extract comments from each Data object
                for (var dataItem in getAllPrayerCommentResponse.data!) {
                  if (dataItem.comments != null && dataItem.comments!.isNotEmpty) {
                    commentList.addAll(dataItem.comments!);
                  }
                }
                setState(() {});
              }

              getAllPrayerRequestApi1();
            }

            if (state.status == LiveLikeIronMenStatus.getAllPrayerCommentsError) {
              print("loginsuccess");
              String message = state.errorData?.message ?? state.error ?? "";
              showToast(context: context, message: message);
              if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
                AppConstants.moveToLoginScreen(context);
              }
            }

            if (state.status ==
                LiveLikeIronMenStatus.deletePrayerRequestCommentSuccess1) {
              print("loginsuccess");
              // DeletePrayerCommentResponse deletePrayerCommentResponse =
              // state.responseData?.response as DeletePrayerCommentResponse;

              // showToast(
              //     context: context,
              //     message: deletePrayerCommentResponse.message ?? "");
              getAllPrayerRequestApi1();
            }

            if (state.status ==
                LiveLikeIronMenStatus.deletePrayerRequestCommentError1) {
              print(state.errorData?.message);
              String message = state.errorData?.message ?? state.error ?? "";
              showToast(context: context, message: message);
              if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
                AppConstants.moveToLoginScreen(context);
              }
            }

            if (state.status == LiveLikeIronMenStatus.addCommentPrayerSuccess) {
              print("loginsuccess");
              AddPrayerCommentResponse addPrayerCommentResponse =
              state.responseData?.response as AddPrayerCommentResponse;

              // showToast(
              //     context: context,
              //     message: addPrayerCommentResponse.message ?? "");
              getAllPrayerRequestApi1();
            }


            if (state.status == LiveLikeIronMenStatus.addCommentPrayerError) {
              print("loginsuccess");
              AddPrayerCommentResponse addPrayerCommentResponse =
              state.responseData?.response as AddPrayerCommentResponse;

              String message = state.errorData?.message ?? state.error ?? "";
              showToast(context: context, message: message);
              if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
                AppConstants.moveToLoginScreen(context);
              }
              // getAllPrayerRequestApi1();
            }

            if (state.status == LiveLikeIronMenStatus.getAllMyPrayersSuccess) {
              GetAllMyPrayerRequestResponse getAllPrayerResponse = state.responseData?.response as GetAllMyPrayerRequestResponse;
              prayerRequestDataList.clear();
              prayerRequestDataList.addAll(getAllPrayerResponse.data!);
            }
            if (state.status == LiveLikeIronMenStatus.getAllMyPrayersSuccess1) {
              GetAllMyPrayerRequestResponse getAllPrayerResponse = state.responseData?.response as GetAllMyPrayerRequestResponse;
              prayerRequestDataList.clear();
              prayerRequestDataList.addAll(getAllPrayerResponse.data!);
            }
            if (state.status == LiveLikeIronMenStatus.hitPrayerSuccess2) {
              Loader.hide();
              String? msg = state.responseData?.response ?? '';
              // UiHelper.toastMessage(msg ?? '');
              getAllPrayerRequestApi1();
            }
            // if (state.status == LiveLikeIronMenStatus.reportPrayerSuccess) {
            //   Loader.hide();
            //   String? msg = state.responseData?.response ?? '';
            //   UiHelper.toastMessage(msg ?? '');
            //   getAllPrayerRequestApi1();
            // }
            if (state.status == LiveLikeIronMenStatus.getAllMyPrayersError) {
              String message = state.errorData?.message ?? state.error ?? "";
              showToast(context: context, message: message);
              if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
                AppConstants.moveToLoginScreen(context);
              }
            }
            if (state.status == LiveLikeIronMenStatus.hitPrayerError2) {
              String message = state.errorData?.message ?? state.error ?? "";
              showToast(context: context, message: message);
              if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
                AppConstants.moveToLoginScreen(context);
              }
            }
            if (state.status == LiveLikeIronMenStatus.reportPrayerError) {
              Loader.hide();
              String message = state.errorData?.message ?? state.error ?? "";
              showToast(context: context, message: message);
              if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
                AppConstants.moveToLoginScreen(context);
              }
            }

            if (state.status == LiveLikeIronMenStatus.deleteMyPrayerSuccess1) {
              DeletePrayerResponse deletePrayerResponse = state.responseData?.response as DeletePrayerResponse;
              // showToast(context: context, message: deletePrayerResponse.message.toString());
              getAllPrayerRequestApi1();
            }

            if (state.status == LiveLikeIronMenStatus.deleteMyPrayerError1) {
              String message = state.errorData?.message ?? state.error ?? "";
              showToast(context: context, message: message);
              if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
                AppConstants.moveToLoginScreen(context);
              }
            }
          }, builder: (context, state) {
        if (state.status == LiveLikeIronMenStatus.getAllMyPrayersLoading) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF0DA9AF)),
          );
        }
        return  prayerRequestDataList.length==0?Padding(
          padding: const EdgeInsets.only(bottom: 220),
          child: Center(child: largeText16(context, 'There is no prayer available',fontSize: 22,fontWeight: FontWeight.w500)),
        ):RefreshIndicator(
          onRefresh: _onRefresh,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: prayerRequestDataList.length,
                  physics: const NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  itemBuilder: (BuildContext context, int index) {
                    final data = prayerRequestDataList[index];

                    return MyPrayerRequestRow( data: data,
                        isCommentLoading:(state.status ==
                            LiveLikeIronMenStatus.getAllPrayerCommentsLoading && (selectedIndex==index)),
                    onCommentIconTapped: ()async{
                      setState(() {
                        selectedIndex = index;
                      }
                      );
                      await BlocProvider.of<LiveLikeIronMenCubit>(context)
                          .getAllPrayerComments(postId: data.id.toString())
                          .whenComplete(() async {
                        await viewAllCommentsBottomSheet(context, data.id.toString(), state);
                      }
                      );
                    },
                    );
                  },
                ),
                const SizedBox(height: 32,),
              ],
            ),
          ),
        );
      }),
    );
  }



  void pushWelcomePage(BuildContext context) {
    // Pop all routes until you reach the root route
    while (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }

    // Push the LoginPage
    pushScreen(
      context,
      screen: const Welcome(),
      pageTransitionAnimation: PageTransitionAnimation.cupertino,
    );
  }


  Future<void> _onRefresh() async{
    isInternetConnected().then((value) {
      if (value = true) {
        BlocProvider.of<LiveLikeIronMenCubit>(context).getAllMyPrayerRequest();
      } else {
        showToast(message: notConnected);
      }
    });
  }

  Future<void> viewAllCommentsBottomSheet(
      BuildContext context, String postId, LiveLikeIronMenState state) {
    //  OnlyAsianState state = BlocProvider.of<OnlyAsianCubit>(context).state;
    //  if (state is TemplateSuccess) {
    print("postId expensive $postId");
    String commentId = "";
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      useRootNavigator: true,
      isScrollControlled: true,
      // This is important for dynamic height
      builder: (context) {
        print("commentlist inside bottomsheet = $commentList");
        return PrayerRequestBottomSheetContent(
            prayerRequestDataList: [],
            commentList: commentList,
          postId: postId, dataList: [],
        );
      },
    );
    // }
  }
}
