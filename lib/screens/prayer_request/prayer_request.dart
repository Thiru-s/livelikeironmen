import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/add_prayer_bookmark_response.dart';
import 'package:live_like_iron_man_flutter/model/add_prayer_comment_response.dart';
import 'package:live_like_iron_man_flutter/model/get_all_prayer_comment_response.dart';
import 'package:live_like_iron_man_flutter/model/getall_prayer_response.dart';
import 'package:live_like_iron_man_flutter/model/report_prayer_response.dart';
import 'package:live_like_iron_man_flutter/screens/prayer_request/add_or_edit_prayer.dart';
import 'package:live_like_iron_man_flutter/screens/prayer_request/prayer_request_bottomsheet_content.dart';
import 'package:live_like_iron_man_flutter/screens/welcome/welcome.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/constants.dart';
import 'package:live_like_iron_man_flutter/utils/custom_appbar1.dart';
import 'package:live_like_iron_man_flutter/utils/custom_drawer.dart';
import 'package:live_like_iron_man_flutter/utils/custom_readmore.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/shared_preference.dart';
import 'package:live_like_iron_man_flutter/utils/strings.dart';
import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:flutter_overlay_loader/flutter_overlay_loader.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PrayerRequest extends StatefulWidget {
  final PersistentTabController tabController;
  const PrayerRequest({super.key, required this.tabController});

  @override
  State<PrayerRequest> createState() => _PrayerRequestState();
}

class _PrayerRequestState extends State<PrayerRequest> {
//  Future<void>? _launched;

  String firstName = "";
  String profileImageUrl = "";
  String userId = "";
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();

  DateTime? _selectedDay;

  List<PrayerDetail> prayerRequestDataList = [];
  List<PrayerBanner> bannerList = [];
  final TextEditingController commentController = TextEditingController();

  List<Comments> commentList = [];
  List<Data1> dataList = [];

  bool sendCommentsClicked = false;

  int bookMarkSelectedIndex = -1;

  int _current = 0;

  int selectedIndex = -1;

  @override
  void initState() {
    getStoredValue();
    getPrayerData();
    super.initState();
  }

  Future<void> getStoredValue() async {
    firstName = PreferenceManager.getStringValue(key: "firstName") ?? '';
    profileImageUrl = PreferenceManager.getStringValue(key: 'profileImageUrl') ?? "";
    userId = PreferenceManager.getStringValue(key: 'userId') ?? "";
    print("userId = $userId");
  }

  Future<void> getAllPrayerRequestApi1() async {
    BlocProvider.of<LiveLikeIronMenCubit>(context).getAllPrayerRequest1();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true, //When false, blocks the current route from being popped.
      onPopInvoked: (didPop) {
        pushWelcomePage(context);
      },
      child: Scaffold(
        backgroundColor: AppColors.bgColor,
        appBar: CustomAppBar1(
            title: 'Prayer Request',
            titleFontSize: 21,
            onTap: () {
              pushWelcomePage(context);
            },
            addWidget: MyInkWell(
              onTap: () async {
                pushScreen(
                  context, withNavBar: false,
                  //  settings: const RouteSettings(name: "/home"),
                  screen: const AddOrEditPrayer(
                      screenType: AppConstants.isFromPrayerRequestScreen),
                  pageTransitionAnimation: PageTransitionAnimation.cupertino,
                ).then((_) {
                  getAllPrayerRequestApi1();
                });
              },
              child: Padding(
                padding: const EdgeInsets.only(right: 18),
                child: Image.asset(
                  "assets/images/add.png",
                  height: 30,
                  width: 30,
                ),
              ),
            )),
        drawer: const CustomDrawer(),
        body: BlocConsumer<LiveLikeIronMenCubit, LiveLikeIronMenState>(
            listener: (context, state) {
          ////////      Like dislike    ////////////////

          if (state.status == LiveLikeIronMenStatus.hitLikeSuccess) {
            print("loginsuccess");
            // HitLikeResponse hitLikeResponse = state.responseData?.response as HitLikeResponse;
            Loader.hide();
            getAllPrayerRequestApi1(); //manish work on these
          }
          if (state.status == LiveLikeIronMenStatus.hitLikeError) {
            print(state.errorData?.message);
            String message = state.errorData?.message ?? state.error ?? "";
            showToast(context: context, message: message);
            if (message.toLowerCase() ==
                AppConstants.yourAccountIsInactivated.toLowerCase()) {
              AppConstants.moveToLoginScreen(context);
            }
            Loader.hide();
          }

          ////////       Prayer    //////////////////////

          if (state.status == LiveLikeIronMenStatus.getAllPrayersSuccess) {
            GetAllPrayerResponse getAllPrayerResponse =
                state.responseData?.response as GetAllPrayerResponse;
            prayerRequestDataList.clear();
            if (getAllPrayerResponse.data != null &&
                getAllPrayerResponse.data!.prayerDetails != null) {
              prayerRequestDataList
                  .addAll(getAllPrayerResponse.data!.prayerDetails!);
            }
            bannerList.clear();
            if (getAllPrayerResponse.data != null &&
                getAllPrayerResponse.data!.banners != null) {
              bannerList.addAll(getAllPrayerResponse.data!.banners!);
            }
          }
          if (state.status == LiveLikeIronMenStatus.getAllPrayersSuccess1) {
            GetAllPrayerResponse getAllPrayerResponse =
                state.responseData?.response as GetAllPrayerResponse;
            prayerRequestDataList.clear();
            if (getAllPrayerResponse.data != null &&
                getAllPrayerResponse.data!.prayerDetails != null) {
              prayerRequestDataList
                  .addAll(getAllPrayerResponse.data!.prayerDetails!);
            }
            bannerList.clear();
            if (getAllPrayerResponse.data != null &&
                getAllPrayerResponse.data!.banners != null) {
              bannerList.addAll(getAllPrayerResponse.data!.banners!);
            }
            setState(() {});
          }
          if (state.status == LiveLikeIronMenStatus.hitPrayerSuccess) {
            Loader.hide();
            String? msg = state.responseData?.response ?? '';
            // UiHelper.toastMessage(msg ?? '');
            getAllPrayerRequestApi1();
          }

          if (state.status == LiveLikeIronMenStatus.getAllPrayersError) {
            String message = state.errorData?.message ?? state.error ?? "";
            showToast(context: context, message: message);
            if (message.toLowerCase() ==
                AppConstants.yourAccountIsInactivated.toLowerCase()) {
              AppConstants.moveToLoginScreen(context);
            }
          }
          if (state.status == LiveLikeIronMenStatus.hitPrayerError) {
            String message = state.errorData?.message ?? state.error ?? "";
            showToast(context: context, message: message);
            if (message.toLowerCase() ==
                AppConstants.yourAccountIsInactivated.toLowerCase()) {
              AppConstants.moveToLoginScreen(context);
            }
          }

          ///
          if (state.status == LiveLikeIronMenStatus.getAllPrayerCommentsSuccess) {
            GetAllPrayerCommentResponse getAllPrayerCommentResponse =
            state.responseData?.response as GetAllPrayerCommentResponse;

            commentList.clear();
            // dataList.clear();

            if (getAllPrayerCommentResponse.data != null && getAllPrayerCommentResponse.data!.isNotEmpty) {
              // Extract comments from each Data object
              for (var dataItem in getAllPrayerCommentResponse.data!) {
                if (dataItem.comments != null && dataItem.comments!.isNotEmpty) {
                  commentList.addAll(dataItem.comments!);
                  dataList.add(dataItem); // ✅ Properly add dataItem instead of referencing index 0

                }
              }
              setState(() {});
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
            print(state.errorData?.message);
            String message = state.errorData?.message ?? state.error ?? "";
            showToast(context: context, message: message);
            if (message.toLowerCase() ==
                AppConstants.yourAccountIsInactivated.toLowerCase()) {
              AppConstants.moveToLoginScreen(context);
            }
          }

          ///

          if (state.status == LiveLikeIronMenStatus.reportPrayerSuccess) {
            print("loginsuccess");
            ReportPrayerResponse reportPrayerResponse =
                state.responseData?.response as ReportPrayerResponse;
            // showToast(
            //     context: context,
            //     message: reportPrayerResponse.message ?? "");
            Loader.hide();
            getAllPrayerRequestApi1();
          }

          if (state.status == LiveLikeIronMenStatus.reportPrayerError) {
            print(state.errorData?.message);
            Loader.hide();
            String message = state.errorData?.message ?? state.error ?? "";
            showToast(context: context, message: message);
            if (message.toLowerCase() ==
                AppConstants.yourAccountIsInactivated.toLowerCase()) {
              AppConstants.moveToLoginScreen(context);
            }
          }

          ///

          ///new

          if (state.status == LiveLikeIronMenStatus.addPrayerBookmarkSuccess) {
            print("loginsuccess");
            AddPrayerBookmarkResponse addPrayerBookmarkResponse =
                state.responseData?.response as AddPrayerBookmarkResponse;
            Loader.hide();
            /*   showToast(
                    context: context,
                    message: addPrayerBookmarkResponse.message ?? "");*/
            getAllPrayerRequestApi1();
          }

          if (state.status == LiveLikeIronMenStatus.addPrayerBookmarkError) {
            print(state.errorData?.message);
            String message = state.errorData?.message ?? state.error ?? "";
            Loader.hide();
            showToast(context: context, message: message);
            if (message.toLowerCase() ==
                AppConstants.yourAccountIsInactivated.toLowerCase()) {
              AppConstants.moveToLoginScreen(context);
            }
          }

          ///
          ///

          if (state.status ==
              LiveLikeIronMenStatus.removePrayerBookmarkSuccess) {
            print("loginsuccess");
            String? msg = state.responseData?.response ?? '';
            Loader.hide();
            /* showToast(
                    context: context,
                    message: msg ?? "");*/
            getAllPrayerRequestApi1();
          }

          if (state.status == LiveLikeIronMenStatus.removePrayerBookmarkError) {
            print(state.errorData?.message);
            String message = state.errorData?.message ?? state.error ?? "";
            Loader.hide();
            showToast(context: context, message: message);
            if (message.toLowerCase() ==
                AppConstants.yourAccountIsInactivated.toLowerCase()) {
              AppConstants.moveToLoginScreen(context);
            }
          }
        }, builder: (context, state) {
          if (state.status == LiveLikeIronMenStatus.getAllPrayersLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF0DA9AF)),
            );
          }
          return RefreshIndicator(
            onRefresh: onRefresh,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  Container(
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(6)),
                    child: (bannerList != null && bannerList.isNotEmpty)
                        ? cachedImageFullHeight(
                            image: bannerList.first.bannerUrl ?? '',
                            errorImage: "assets/images/post1.png")
                        : cachedImageFullHeight(
                            image: '', errorImage: "assets/images/post1.png"),
                  ),
                  prayerRequestDataList.isEmpty
                      ? Center(
                          child: Padding(
                          padding: const EdgeInsets.only(top: 50.0),
                          child: largeText16(
                              context, 'There is no prayer available',
                              fontSize: 22, fontWeight: FontWeight.w500),
                        ))
                      : ListView.builder(
                          shrinkWrap: true,
                          itemCount: prayerRequestDataList.length,
                          physics: const NeverScrollableScrollPhysics(),
                          scrollDirection: Axis.vertical,
                          itemBuilder: (BuildContext context, int index) {
                            final data = prayerRequestDataList[index];
                            return prayerRequestRow(data, index, state);
                          },
                        ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Future<String?> newProductDialog(BuildContext context) {
    return showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: AppColors.bgColor,
              elevation: 0,
              insetPadding: const EdgeInsets.all(22),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              // titlePadding: const EdgeInsets.only(left: 16, right: 16, top: 24, bottom: 20),
              contentPadding: EdgeInsets.zero,
              //  title: Center(child: largeText16(context, 'New Product', fontSize: 24, fontWeight: FontWeight.w700),),
              actionsOverflowButtonSpacing: 6.0,
              content: Container(
                width: double.maxFinite,
                decoration: BoxDecoration(
                  //  color: Colors.red,
                  borderRadius: BorderRadius.circular(10.0),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.whiteColor.withOpacity(0.25),
                      blurRadius: 6.0,
                      spreadRadius: 2.0,
                      offset: const Offset(0, 6),
                    ),
                    const BoxShadow(
                      color: AppColors.bgColor,
                      blurRadius: 0.0,
                      spreadRadius: 2.0,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                    child: TableCalendar(
                  firstDay: DateTime.utc(2010, 10, 16),
                  lastDay: DateTime.utc(2030, 3, 14),
                  focusedDay: _focusedDay,
                  calendarFormat: _calendarFormat,
                  selectedDayPredicate: (day) {
                    return isSameDay(_selectedDay, day);
                  },
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                    Navigator.pop(
                        context); // Close the dialog after selecting a day
                  },
                  onFormatChanged: (format) {
                    if (_calendarFormat != format) {
                      setState(() {
                        _calendarFormat = format;
                      });
                    }
                  },
                  onPageChanged: (focusedDay) {
                    _focusedDay = focusedDay;
                  },
                  calendarStyle: const CalendarStyle(
                    //     cellMargin : const EdgeInsets.all(6.0),
                    //   cellPadding : const EdgeInsets.all(0),
                    outsideDaysVisible: false,
                    defaultTextStyle: TextStyle(color: Colors.white),
                    weekendTextStyle: TextStyle(color: Colors.white),
                    todayDecoration: BoxDecoration(
                      color: Colors.white24,
                      shape: BoxShape.circle,
                    ),
                    selectedDecoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    selectedTextStyle: TextStyle(color: Colors.black),
                    todayTextStyle: TextStyle(color: Colors.black),
                  ),
                  headerStyle: HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                    leftChevronIcon: const Icon(Icons.keyboard_arrow_left,
                        color: Colors.white, size: 27),
                    rightChevronIcon: const Icon(Icons.keyboard_arrow_right,
                        color: Colors.white, size: 27),
                    titleTextStyle: GoogleFonts.metrophobic(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 18),
                    headerPadding: const EdgeInsets.only(top: 4, bottom: 4),
                    headerMargin: const EdgeInsets.only(bottom: 14),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                            width: 1.0,
                            color: Colors.white,
                            style: BorderStyle.solid),
                      ),
                    ),
                  ),
                  daysOfWeekStyle: DaysOfWeekStyle(
                    weekdayStyle: GoogleFonts.metrophobic(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16),
                    weekendStyle: GoogleFonts.metrophobic(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16),
                  ),
                  daysOfWeekHeight: 24.0,
                )),
              ),
            );
          },
        );
      },
    );
  }

  void _showCalendarDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          content: Container(
            width: MediaQuery.of(context).size.width * 0.9, // Set a fixed width
            child: TableCalendar(
              firstDay: DateTime.utc(2010, 10, 16),
              lastDay: DateTime.utc(2030, 3, 14),
              focusedDay: _focusedDay,
              calendarFormat: _calendarFormat,
              selectedDayPredicate: (day) {
                return isSameDay(_selectedDay, day);
              },
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
                Navigator.pop(
                    context); // Close the dialog after selecting a day
              },
              onFormatChanged: (format) {
                if (_calendarFormat != format) {
                  setState(() {
                    _calendarFormat = format;
                  });
                }
              },
              onPageChanged: (focusedDay) {
                _focusedDay = focusedDay;
              },
              calendarStyle: const CalendarStyle(
                outsideDaysVisible: false,
                defaultTextStyle: TextStyle(color: Colors.white),
                weekendTextStyle: TextStyle(color: Colors.white),
                todayDecoration: BoxDecoration(
                  color: Colors.white24,
                  shape: BoxShape.circle,
                ),
                selectedDecoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                selectedTextStyle: TextStyle(color: Colors.black),
                todayTextStyle: TextStyle(color: Colors.black),
              ),
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                leftChevronIcon: const Icon(Icons.keyboard_arrow_left,
                    color: Colors.white, size: 27),
                rightChevronIcon: const Icon(Icons.keyboard_arrow_right,
                    color: Colors.white, size: 27),
                titleTextStyle: GoogleFonts.metrophobic(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 18),
                headerPadding: const EdgeInsets.only(top: 4, bottom: 4),
                headerMargin: const EdgeInsets.only(bottom: 14),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                        width: 1.0,
                        color: Colors.white,
                        style: BorderStyle.solid),
                  ),
                ),
              ),
              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: GoogleFonts.metrophobic(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16),
                weekendStyle: GoogleFonts.metrophobic(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16),
              ),
              daysOfWeekHeight: 24.0,
            ),
          ),
        );
      },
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
    // Navigator.pushAndRemoveUntil(
    //   context,
    //   MaterialPageRoute(builder: (context) => const Welcome()),
    //       (Route<dynamic> route) => false,
    // );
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
        print("datalist inside bottomsheet = $dataList");
        return PrayerRequestBottomSheetContent(
            prayerRequestDataList: prayerRequestDataList,
            commentList: commentList,
            postId: postId,
            dataList :dataList
        );
      },
    );
    // }
  }

  String getDisplayName(Comments commentData) {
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

  Future<void> onRefresh() async {
    getPrayerData();
  }

   hitLikeApi(Map<String, dynamic> hitLikeData) {
    AppConstants.isInternetConnected().then((value) async {
      if (value) {
        await BlocProvider.of<LiveLikeIronMenCubit>(context)
            .hitLikeOrUnlike(hitLikeData);
      } else {
        showToast(message: Strings.noInternetConnection);
      }
    });
  }

  void getPrayerData() {
    isInternetConnected().then((value) {
      if (value) {
        BlocProvider.of<LiveLikeIronMenCubit>(context).getAllPrayerRequest();
      } else {
        showToast(message: notConnected);
      }
    });
  }

  smallTextWidget12(BuildContext context, String msg,
      {double fontSize = 12,
      Color textColor = AppColors.whiteColor,
      TextAlign textAlign = TextAlign.start,
      FontWeight fontWeight = FontWeight.normal, //FontWeight.w400
      FontStyle fontStyle = FontStyle.normal,
      int? maxLines,
      double? lineHeight,
      TextOverflow? overflow,
      bool isUnderlined = false,
      bool isTextExpanded = false}) {
    return Text(msg,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        style: Theme.of(context).textTheme.headlineSmall!.copyWith(
              fontFamily: AppConstants.fontFamily,
              fontSize: fontSize,
              fontWeight: fontWeight,
              color: localIsDarkMode
                  ? msg == 'Post'
                      ? textColor
                      : const Color(0xffFFFFFF)
                  : textColor,
              height: lineHeight,
              decoration:
                  isUnderlined ? TextDecoration.underline : TextDecoration.none,
            ));
  }

  Widget prayerRequestRow(data, index, state) {
    final data = prayerRequestDataList[index];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UiHelper.verticalSpace(height: 20),
        Row(
          children: [
            ClipOval(
                child: cachedImageWidget(
                    image:
                        (data.isAnonmyous != null && data.isAnonmyous == true)
                            ? ""
                            : "${data.postedBy?.profileUrl ?? ''}")),
            UiHelper.horizontalSpace(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  (data.isAnonmyous != null && data.isAnonmyous == false)
                      ? Flexible(
                          child: largeText16(
                              context, data.postedBy?.firstName ?? '',
                              fontWeight: FontWeight.w700,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                        )
                      : largeText16(context, 'Anonymous',
                          fontWeight: FontWeight.w700,
                          maxLines: 1,
                          textColor: AppColors.whiteColor,
                          overflow: TextOverflow.ellipsis),
                  smallText12(
                    // context, data.timeStamp??'',
                    context,
                    data.createdAt != null
                        ? AppConstants.getTime(data.createdAt!)
                        : "",
                    fontWeight: FontWeight.w500, fontSize: 10,
                  ),
                ],
              ),
            ),
          ],
        ).pOnly(left: 16, right: 16),
        UiHelper.verticalSpace(height: 4),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            largeText16(context, data.title.toString(),
                fontWeight: FontWeight.w700),
            UiHelper.verticalSpace(height: 8),
            ExpandableText(
              text: data.description.toString(),
            ),
            UiHelper.verticalSpace(height: 8),
          ],
        ).pOnly(left: 16, right: 16),
        UiHelper.verticalSpace(height: 14),
        Container(
            width: double.infinity,
            padding:
                const EdgeInsets.only(top: 8, left: 18, right: 20, bottom: 8),
            child: Row(
              children: [
                MyInkWell(
                  onTap: () async {
                    BlocProvider.of<LiveLikeIronMenCubit>(context).hitPrayerCall(
                            data.id ?? '', !(data.isPrayed ?? false));
                    loader(context);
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
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SvgPicture.asset('assets/images/pray.svg',
                            color: data.isPrayed == true
                                ? Colors.white
                                : Colors.black, /* width: 20,height: 20,*/
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      smallText12(
                          context, "${data.prayerCount.toString()} Prayers",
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
                    MyInkWell(
                      onTap: () async {
                        setState(() {
                          selectedIndex = index;
                        });
                        print("IN PRAYER");
                        print(jsonEncode(dataList));
                        commentController.text = "";
                        await BlocProvider.of<LiveLikeIronMenCubit>(context)
                            .getAllPrayerComments(postId: data.id.toString())
                            .whenComplete(() async {
                          // if(state.status == LiveLikeIronMenStatus.getAllCommentsSuccess){
                          await viewAllCommentsBottomSheet(
                              context,
                              prayerRequestDataList[index].id.toString(),
                              state);
                          // }
                        });


                      },
                      // child:  state.status == LiveLikeIronMenStatus.getAllPrayerCommentsLoading?const Center(child: CircularProgressIndicator()):customImageAsset(
                      //                   imagePath: 'assets/images/comments.png',
                      //                   height: 28,
                      //                   width: 28),

                      child: state.status == LiveLikeIronMenStatus.getAllPrayerCommentsLoading
                          ? selectedIndex == index
                              ? const Center(
                                  child: SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        color: Colors.pink,
                                        strokeWidth: 1.6,
                                      )))
                              : customImageAsset(
                                  imagePath: 'assets/images/comments.png',
                                  height: 25,
                                  width: 25)
                          : customImageAsset(
                              imagePath: 'assets/images/comments.png',
                              height: 25,
                              width: 25),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    smallText12(context,
                        '${prayerRequestDataList[index].commentsCount.toString()} Comment',
                        fontSize: 10),
                  ],
                ),
                const SizedBox(
                  width: 18,
                ),
                Column(
                  children: [
                    const SizedBox(
                      height: 6,
                    ),
                    MyInkWell(
                      onTap: () async {
                        setState(() {
                          bookMarkSelectedIndex = index;
                        });
                        if (prayerRequestDataList[index].isBookmarked != null &&
                            prayerRequestDataList[index].isBookmarked!) {
                          BlocProvider.of<LiveLikeIronMenCubit>(context)
                              .removePrayerBookmark(postId: data.id.toString())
                              .whenComplete(() {
                            // getAllPrayerRequestApi1();
                          });
                          loader(context);
                        } else {
                          Map<String, dynamic> prayerBookmarkData = {
                            "bookmark_type": "prayer",
                            "admin_post_id":
                                prayerRequestDataList[index].id.toString()
                          };
                          BlocProvider.of<LiveLikeIronMenCubit>(context)
                              .addPrayerBookmark(prayerBookmarkData);
                          loader(context);
                        }
                      },
                      // child: (state.status == LiveLikeIronMenStatus.addPrayerBookmarkLoading || state.status == LiveLikeIronMenStatus.removePrayerBookmarkLoading)?bookMarkSelectedIndex==index?const Center(child: SizedBox(
                      //     height: 25, width: 16, child: CircularProgressIndicator(color: Colors.pink,strokeWidth: 1.6,))):
                      // customImageAsset(
                      //     imagePath: 'assets/images/bookmarkWhite.png',
                      //     height: 25,
                      //     width: 16):(data.isBookmarked!=null &&
                      //     prayerRequestDataList[index].isBookmarked!)?const Icon(
                      //   Icons.bookmark, color: Colors.pink,
                      //   size: 27,):customImageAsset(
                      //     imagePath: 'assets/images/bookmarkWhite.png',
                      //     height: 25,
                      //     width: 16),
                      child: (data.isBookmarked != null &&
                              prayerRequestDataList[index].isBookmarked!)
                          ? const Icon(
                              Icons.bookmark,
                              color: Colors.pink,
                              size: 25,
                            )
                          : customImageAsset(
                              imagePath: 'assets/images/bookmarkWhite.png',
                              height: 25,
                              width: 16),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    smallText12(context, 'Bookmark', fontSize: 10),
                  ],
                ),
                const SizedBox(
                  width: 18,
                ),
                (data.postedBy != null &&
                        data.postedBy!.id != null &&
                        userId == data.postedBy!.id.toString())
                    ? Container()
                    : Column(
                        children: [
                          const SizedBox(
                            height: 6,
                          ),
                          MyInkWell(
                            onTap: () async {
                              // BlocProvider.of<LiveLikeIronMenCubit>(context).reportPrayerCall(data.id??'');
                              if (data.isReported != null && data.isReported!) {
                                Map<String, dynamic> reportData = {
                                  "post_id": data.id.toString(),
                                  "is_reported": false
                                };
                                BlocProvider.of<LiveLikeIronMenCubit>(context)
                                    .reportPrayerCall(reportData: reportData);
                              } else {
                                Map<String, dynamic> reportData = {
                                  "post_id": data.id.toString(),
                                  "is_reported": true
                                };
                                BlocProvider.of<LiveLikeIronMenCubit>(context)
                                    .reportPrayerCall(reportData: reportData);
                              }

                              loader(context);
                            },
                            child: Icon(
                              Icons.report_gmailerrorred_outlined,
                              color:
                                  (data.isReported != null && data.isReported!)
                                      ? Colors.pink
                                      : AppColors.whiteColor,
                              size: 25,
                            ),
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          smallText12(context, 'Report', fontSize: 10),
                        ],
                      ),
              ],
            )),
        const Divider(
          thickness: 0.5,
        ),
      ],
    );
  }
}
