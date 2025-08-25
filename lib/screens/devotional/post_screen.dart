import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_overlay_loader/flutter_overlay_loader.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/get_all_comment_response.dart';
import 'package:live_like_iron_man_flutter/model/get_daily_devotional_response.dart';
import 'package:live_like_iron_man_flutter/model/hit_like_response.dart';
import 'package:live_like_iron_man_flutter/model/report_comment_success.dart';
import 'package:live_like_iron_man_flutter/screens/devotional/add_edit_devotional_content.dart';
import 'package:live_like_iron_man_flutter/screens/devotional/devotional_comment_bottomsheet_content.dart';
import 'package:live_like_iron_man_flutter/screens/welcome/welcome.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/constants.dart';
import 'package:live_like_iron_man_flutter/utils/custom_appbar.dart';
import 'package:live_like_iron_man_flutter/utils/custom_appbar1.dart';
import 'package:live_like_iron_man_flutter/utils/custom_drawer.dart';
import 'package:live_like_iron_man_flutter/utils/custom_readmore.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/push_notificaiton_service.dart';
import 'package:live_like_iron_man_flutter/utils/strings.dart';
import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:share_plus/share_plus.dart';

class PostScreen extends StatefulWidget {
  final String? sharedPostDateTimestamp;
  final bool? isDateTimeFromLink;
  const PostScreen(
      {super.key,
      this.sharedPostDateTimestamp,
      this.isDateTimeFromLink = false});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
//  Future<void>? _launched;

  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  List<DevotionalDetail> getDailyDevotionalList = [];
  List<BannerData> bannerList = [];
  final List postListData = [
    {
      "time": "2hrs ago",
      "title": "Christianity",
      "content":
          "Christianity, major religion stemming from the life, teachings, and death of Jesus of Nazareth (the Christ, or the Anointed One of God) in the 1st century CE. It has become the largest of the world’s religions and, geographically, the most widely diffused of all faiths. It has a constituency of more than two billion believers. Its largest groups are the Roman Catholic Church, the Eastern Orthodox churches, and the Protestant churches.",
      "credits": "Britannica",
      "link": "https://www.britannica.com/topic/Christianity",
      "image": "assets/images/post1.png",
      "likeCount": "102",
      "commentCount": "33"
    },
    {
      "time": "4hrs ago",
      "title": "Jesus Christ’s nature",
      "content":
          "The collection of materials that are accepted as part of the Bible by a particular religious tradition or community is called a biblical canon. Believers in the Bible generally consider it to be a product of divine inspiration, but the way they understand what that means and interpret the text varies",
      "credits": "Kuku",
      "link": "https://kukufm.com/",
      "image": "assets/images/post2.jpg",
      "likeCount": "121",
      "commentCount": "23"
    },
    {
      "time": "6hrs ago",
      "title": "The essence and identity of Christianity",
      "content":
          "There are three major historical versions of the Hebrew Bible: the Septuagint, the Masoretic Text, and the Samaritan Pentateuch (which contains only the first five books). They are related but do not share the same paths of development. The Septuagint, or the LXX, is a translation of the Hebrew scriptures, and some related texts, into Koine Greek, and is believed to have been carried out by approximately seventy or seventy-two scribes",
      "credits": "gaana",
      "link": "https://gaana.com/playlist/sr-ynghx-musicgana",
      "image": "assets/images/post3.jpg",
      "likeCount": "32",
      "commentCount": "11"
    },
    {
      "time": "1day ago",
      "title": "The Christian community and the world",
      "content":
          "Lorem Ipsums simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley.Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard.",
      "credits": "gaana",
      "link": "https://gaana.com/playlist/sr-ynghx-musicgana",
      "image": "assets/images/post4.jpg",
      "likeCount": "39",
      "commentCount": "2"
    },
    {
      "time": "2day ago",
      "title": "The church and Western states",
      "content":
          "In the political vacuum that arose in the West because of the invasion by the German tribes, the Roman church was the single institution that preserved in its episcopal dioceses the Roman provincial arrangement. In its administration of justice the church largely depended upon the old imperial law and—in a period of legal and administrative chaos—was viewed as the only guarantor of order. ",
      "credits": "Britannica",
      "link":
          "https://www.britannica.com/topic/Christianity/The-history-of-church-and-state",
      "image": "assets/images/post1.png",
      "likeCount": "542",
      "commentCount": "21"
    },
  ];

  final TextEditingController commentController = TextEditingController();

  List<CommentData> commentList = [];
  List<DataD> dataList = [];
  bool sendCommentsClicked = false;
  int _current = 0;

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    /*  isInternetConnected().then((value) {
      if (value = true) {
        BlocProvider.of<LiveLikeIronMenCubit>(context).getDailyDevotional();
      } else {
        showToast(message: notConnected);
      }
    });*/
    if (widget.isDateTimeFromLink != null &&
        widget.isDateTimeFromLink! &&
        widget.sharedPostDateTimestamp != null &&
        widget.sharedPostDateTimestamp!.isNotEmpty) {
      // DateTime dateTime = DateTime.parse(widget.sharedPostDateTimestamp!);
      DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(
          int.parse(widget.sharedPostDateTimestamp!));

      // WidgetsBinding.instance.addPostFrameCallback((_){

      _selectedDay = dateTime;
      //   setState(() {
      //
      //   });
      // });
    }

    getData(selectedDate: _selectedDay);
    super.initState();
  }

  Future<void> getData({DateTime? selectedDate}) async {
    AppConstants.isInternetConnected().then((value) {
      if (value) {
        if (selectedDate != null) {
          String formattedDate = DateFormat('dd-MM-yyyy').format(selectedDate);
          BlocProvider.of<LiveLikeIronMenCubit>(context)
              .getDailyDevotional(date: formattedDate);
        } else {
          BlocProvider.of<LiveLikeIronMenCubit>(context).getDailyDevotional();
        }
      } else {
        showToast(message: Strings.noInternetConnection);
      }
    });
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

  Future<void> _launchInAppWithBrowserOptions(Uri url) async {
    if (!await launchUrl(
      url,
      mode: LaunchMode.inAppBrowserView,
      browserConfiguration: const BrowserConfiguration(/*showTitle: true*/),
    )) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true, //When false, blocks the current route from being popped.
      onPopInvoked: (didPop) {
        //do your logic here:
        // pushWelcomePage(context);

        // Navigator.pushAndRemoveUntil(
        //   context,
        //   MaterialPageRoute(builder: (context) => const Welcome()),
        //       (Route<dynamic> route) => false,
        // );
        // Navigator.of(navigatorKey.currentState!.context).popUntil((route) => route.isFirst);

        // Navigator.pushReplacement(navigatorKey.currentState!.context, MaterialPageRoute(builder: (_) => Welcome()));
        //  Navigator.pop(context);
      },
      child: Scaffold(
        backgroundColor: AppColors.bgColor,
        appBar: CustomAppBar1(
          titleFontSize: 21,
          // fontWeight: FontWeight.w800,

          title: 'Daily Devotional ${getSelectedDateDevotion()}',
          onTap: () {
            pushWelcomePage(navigatorKey.currentState!.context);
          },

        ),
        drawer: const CustomDrawer(),
        body: BlocConsumer<LiveLikeIronMenCubit, LiveLikeIronMenState>(
            listener: (context, state) {
          if (state.status == LiveLikeIronMenStatus.getDailyDevotionalSuccess) {
            GetDailyDevotionalResponse getDailyDevotionalResponse =
                state.responseData?.response as GetDailyDevotionalResponse;
            getDailyDevotionalList.clear();
            if (getDailyDevotionalResponse.data!.devotionalDetails != null) {
              getDailyDevotionalList
                  .addAll(getDailyDevotionalResponse.data!.devotionalDetails!);
            }
            bannerList.clear();
            if (getDailyDevotionalResponse.data!.banners != null) {
              bannerList.addAll(getDailyDevotionalResponse.data!.banners!);
            }
            setState(() {});
          }
          if (state.status ==
              LiveLikeIronMenStatus.getDailyDevotionalSuccess1) {
            GetDailyDevotionalResponse getDailyDevotionalResponse =
                state.responseData?.response as GetDailyDevotionalResponse;
            getDailyDevotionalList.clear();
            if (getDailyDevotionalResponse.data!.devotionalDetails != null) {
              getDailyDevotionalList
                  .addAll(getDailyDevotionalResponse.data!.devotionalDetails!);
            }
            bannerList.clear();
            if (getDailyDevotionalResponse.data!.banners != null) {
              bannerList.addAll(getDailyDevotionalResponse.data!.banners!);
            }
            // setState(() {
            //
            // });
          }
          if (state.status == LiveLikeIronMenStatus.addBookMarkSuccess) {
            String? msg = state.responseData?.response ?? '';
            UiHelper.toastMessage(msg ?? '');
            getDailyDevotional1(
                selectedDate: _selectedDay); //manish work on these
          }
          if (state.status ==
              LiveLikeIronMenStatus.removeBookmarkHomePageSuccess) {
            String? msg = state.responseData?.response ?? '';
            UiHelper.toastMessage(msg ?? '');
            getDailyDevotional1(
                selectedDate: _selectedDay); //manish work on these

            // if(_selectedDay!=null){
            // }else{
            //   getDailyDevotional1(selectedDate: _selectedDay);//manish work on these
            // }
          }
          if (state.status == LiveLikeIronMenStatus.addBookMarkError) {
            String message = state.errorData?.message ?? state.error ?? "";
            showToast(context: context, message: message);
            if (message.toLowerCase() ==
                AppConstants.yourAccountIsInactivated.toLowerCase()) {
              AppConstants.moveToLoginScreen(context);
            }
          }
          if (state.status ==
              LiveLikeIronMenStatus.removeBookmarkHomePageError) {
            String message = state.errorData?.message ?? state.error ?? "";
            showToast(context: context, message: message);
            if (message.toLowerCase() ==
                AppConstants.yourAccountIsInactivated.toLowerCase()) {
              AppConstants.moveToLoginScreen(context);
            }
          }

          if (state.status == LiveLikeIronMenStatus.getDailyDevotionalError) {
            String message = state.errorData?.message ?? state.error ?? "";
            showToast(context: context, message: message);
            if (message.toLowerCase() ==
                AppConstants.yourAccountIsInactivated.toLowerCase()) {
              AppConstants.moveToLoginScreen(context);
            }
          }

          if (state.status == LiveLikeIronMenStatus.hitLikeSuccess) {
            print("loginsuccess");
            HitLikeResponse hitLikeResponse =
                state.responseData?.response as HitLikeResponse;
            Loader.hide();
            print("selectedday = $_selectedDay");
            getDailyDevotional1(
                selectedDate: _selectedDay); //manish work on these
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

          if (state.status == LiveLikeIronMenStatus.getAllCommentsSuccess) {
            GetAllCommentsResponse getAllCommentsResponse =
                state.responseData?.response as GetAllCommentsResponse;
            commentList.clear();
            if (getAllCommentsResponse.data != null &&
                getAllCommentsResponse.data!.isNotEmpty &&
                getAllCommentsResponse.data!.first.comments != null &&
                getAllCommentsResponse.data!.first.comments!.isNotEmpty) {
              commentList = getAllCommentsResponse.data!.first.comments!;
              dataList = getAllCommentsResponse.data!;
              setState(() {});
              // _showCommentsBottomSheet(context);
              // viewAllCommentsBottomSheet(
              //     context,
              //     bottomSheetPostId);
              // showToast(message: getAllCommentsResponse.message.toString());
            }
          }

          if (state.status == LiveLikeIronMenStatus.getAllCommentsError) {
            print(state.errorData?.message);
            String message = state.errorData?.message ?? state.error ?? "";
            showToast(context: context, message: message);
            if (message.toLowerCase() ==
                AppConstants.yourAccountIsInactivated.toLowerCase()) {
              AppConstants.moveToLoginScreen(context);
            }
          }

          if (state.status == LiveLikeIronMenStatus.addCommentSuccess) {
            print("selected date = $_selectedDay");
            getDailyDevotional1(selectedDate: _selectedDay);
          }

          if (state.status == LiveLikeIronMenStatus.reportCommentSuccess) {
            ReportCommentResponse reportCommentResponse =
                state.responseData?.response as ReportCommentResponse;
            showToast(
                context: context,
                message: reportCommentResponse.message.toString());
          }

          if (state.status == LiveLikeIronMenStatus.reportCommentError) {
            print(state.errorData?.message);
            String message = state.errorData?.message ?? state.error ?? "";
            showToast(context: context, message: message);
            if (message.toLowerCase() ==
                AppConstants.yourAccountIsInactivated.toLowerCase()) {
              AppConstants.moveToLoginScreen(context);
            }
          }
        }, builder: (context, state) {
          if (state.status == LiveLikeIronMenStatus.getDailyDevotionalLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF0DA9AF)),
            );
          }
          return RefreshIndicator(
            onRefresh: _refreshPage,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  (bannerList.isNotEmpty && bannerList.first.bannerUrl != null)
                      ? Container(
                          decoration: BoxDecoration(
                              // color: Colors.grey,
                              borderRadius: BorderRadius.circular(6)),
                          // child: CarouselSlider(
                          //   carouselController: _controller,
                          //   options: CarouselOptions(
                          //     height: 300.0,
                          //     enlargeCenterPage: false,
                          //     autoPlay: false,
                          //     scrollPhysics: const NeverScrollableScrollPhysics(),
                          //     // aspectRatio: 16 / 9,
                          //     autoPlayCurve: Curves.fastOutSlowIn,
                          //     enableInfiniteScroll: true,
                          //     autoPlayAnimationDuration: Duration(milliseconds: 800),
                          //     viewportFraction: 1,
                          //     // onPageChanged: (index, reason) {
                          //     //   setState(() {
                          //     //     _current = index;
                          //     //   });
                          //     // },
                          //   ),
                          //   items: bannerList.map((i) {
                          //
                          //     return Builder(
                          //       builder: (BuildContext context) {
                          //         return  Center(
                          //           child: cachedImageFullHeight(image: i.bannerUrl ?? '',
                          //               errorImage: "assets/images/post1.png"),
                          //         );
                          //       },
                          //     );
                          //   }).toList(),
                          // ),
                          child: cachedImageFullHeight(
                              image: bannerList.first.bannerUrl ?? '',
                              errorImage: "assets/images/post1.png"),
                        )
                      : Container(),
                  UiHelper.verticalSpace(),
                  const Divider(
                    thickness: 0.5,
                  ),
                  // bannerList.isNotEmpty?Row(
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   children: bannerList.asMap().entries.map((entry) {
                  //     return GestureDetector(
                  //       onTap: () => _controller.animateToPage(entry.key),
                  //       child: Container(
                  //         width: 12.0,
                  //         height: 12.0,
                  //         margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                  //         decoration: BoxDecoration(
                  //           shape: BoxShape.circle,
                  //           //    color: (Theme.of(context).brightness == Brightness.dark
                  //           //                             ? Colors.white
                  //           //                             : Colors.black)
                  //           color: (Theme.of(context).brightness == Brightness.dark
                  //               ? Colors.orange
                  //               : Colors.deepOrange)
                  //               .withOpacity(_current == entry.key ? 0.9 : 0.4),
                  //         ),
                  //       ),
                  //     );
                  //   }).toList(),
                  // ):Container(),
                  getDailyDevotionalList.length == 0
                      ? Padding(
                          padding: const EdgeInsets.only(top: 180),
                          child: Center(
                              child: largeText16(
                                  context, 'There is no devotional content',
                                  fontSize: 18)),
                        )
                      : MediaQuery.removePadding(
                          context: context,
                          removeTop: true,
                          child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: getDailyDevotionalList.length,
                            physics: const NeverScrollableScrollPhysics(),
                            scrollDirection: Axis.vertical,
                            itemBuilder: (BuildContext context, int index) {
                              final data = getDailyDevotionalList[index];
                              String sculpture = data.sculpture.toString();
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  UiHelper.verticalSpace(height: 12),
                                  // Row(
                                  //   children: [
                                  //     customImageAsset(
                                  //         imagePath: 'assets/images/adminLogo.png',
                                  //         height: 60,
                                  //         width: 60),
                                  //     UiHelper.horizontalSpace(width: 14),
                                  //     Expanded(
                                  //       child: Column(
                                  //         crossAxisAlignment: CrossAxisAlignment.start,
                                  //         mainAxisSize: MainAxisSize.min,
                                  //         children: [
                                  //           Flexible(child: largeText16(
                                  //               context, 'Live Like Iron Man',
                                  //               fontWeight: FontWeight.w700,
                                  //               maxLines: 2,
                                  //               overflow: TextOverflow.ellipsis)),
                                  //           smallText12(context, _getTime(data) ?? '',
                                  //               fontWeight: FontWeight.w500,
                                  //               fontSize: 10),
                                  //         ],
                                  //       ),
                                  //     ),
                                  //   ],
                                  // ).pOnly(left: 16, right: 16),
                                  UiHelper.verticalSpace(height: 14),
                                  (data.bannerUrl != null &&
                                          data.bannerUrl!.isNotEmpty)
                                      ? Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Center(
                                            child: cachedImageFullHeight(
                                                image: data.bannerUrl ?? '',
                                                errorImage:
                                                    "assets/images/post1.png"),
                                          ),
                                        )
                                      : Container(),

                                  UiHelper.verticalSpace(height: 8),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      largeText16(context, data.title ?? '',
                                          fontWeight: FontWeight.w700),
                                      UiHelper.verticalSpace(height: 8),
                                      // ExpandableText(text: data.description ?? '',),
                                      mediumText14(
                                        context,
                                        data.description ?? '',
                                      ),
                                      /* smallText12(
                                    context, data.description ?? '', fontSize: 12,
                                    fontWeight: FontWeight.w400),*/
                                      UiHelper.verticalSpace(height: 8),
                                      Row(
                                        children: [
                                          Expanded(
                                              child: mediumText14(context,
                                                  "Author: ${data.author.toString()}",
                                                  fontWeight: FontWeight.w700)),
                                        ],
                                      ),

                                      UiHelper.verticalSpace(height: 8),
                                      // Row(
                                      //   children: [
                                      //     Expanded(child: smallText12(context, 'Dig Deeper in Scriptures: ${data.sculpture.toString()}',fontWeight: FontWeight.w700)),
                                      //     // Expanded(child: smallText12(context, 'Credits: "Christianity',fontWeight: FontWeight.w700)),
                                      //   ],
                                      // ),
                                      (data.sculpture != null &&
                                              data.sculpture!.isNotEmpty)
                                          ? Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                // mediumText14(context, 'Dig Deeper in Scriptures: ',
                                                //     fontWeight: FontWeight.w700),
                                                mediumText14(context,
                                                    'Read the Scripture: ',
                                                    fontWeight:
                                                        FontWeight.w700),
                                                Expanded(
                                                  // child: MyInkWell(
                                                  //   onTap: () async =>
                                                  //       setState(() {
                                                  //         Uri uri = Uri.parse(addHttpIfNeeded(data.sculpture ?? ''));
                                                  //         String scheme = uri
                                                  //             .scheme; // Extract the scheme
                                                  //         String host = uri.host;
                                                  //         String path = uri.path;
                                                  //         final Uri toLaunch = Uri(
                                                  //             scheme: scheme,
                                                  //             host: host,
                                                  //             path: path);
                                                  //         //       _launched = _launchInAppWithBrowserOptions(toLaunch);
                                                  //         _launchInAppWithBrowserOptions(
                                                  //             toLaunch);
                                                  //       }),
                                                  //   child: Text(data.sculpture ?? '',
                                                  //     style: GoogleFonts.roboto(
                                                  //         fontWeight: FontWeight.w700,
                                                  //         fontSize: 12,
                                                  //         color: const Color(0xff6AB8FF)),
                                                  //   ),
                                                  // ),
                                                  child: HtmlWidget(sculpture,
                                                      // "<div style = 'color:skyBlue'>$sculpture</div>",
                                                      textStyle: const TextStyle(
                                                          color: AppColors
                                                              .linkColor,
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          decoration:
                                                              TextDecoration
                                                                  .underline,
                                                          decorationColor: AppColors
                                                              .linkUnderlineColor),
                                                      onTapUrl: (url) {
                                                    Uri uri = Uri.parse(
                                                        addHttpIfNeeded(
                                                            url ?? ''));
                                                    String scheme = uri
                                                        .scheme; // Extract the scheme
                                                    String host = uri.host;
                                                    String path = uri.path;
                                                    final Uri toLaunch = Uri(
                                                        scheme: scheme,
                                                        host: host,
                                                        path: path);
                                                    // _launched = _launchInAppWithBrowserOptions(toLaunch);

                                                    _launchInAppWithBrowserOptions(
                                                        toLaunch);
                                                    return true;
                                                  }),
                                                ),
                                              ],
                                            )
                                          : Container(),
                                      UiHelper.verticalSpace(height: 4),
                                      (data.url != null && data.url!.isNotEmpty)
                                          ? Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                mediumText14(
                                                    context, 'Author Website: ',
                                                    fontWeight:
                                                        FontWeight.w700),
                                                Expanded(
                                                  child: MyInkWell(
                                                    onTap: () async =>
                                                        setState(() {
                                                      Uri uri = Uri.parse(
                                                          addHttpIfNeeded(
                                                              data.url ?? ''));
                                                      String scheme = uri
                                                          .scheme; // Extract the scheme
                                                      String host = uri.host;
                                                      String path = uri.path;
                                                      final Uri toLaunch = Uri(
                                                          scheme: scheme,
                                                          host: host,
                                                          path: path);
                                                      //       _launched = _launchInAppWithBrowserOptions(toLaunch);
                                                      _launchInAppWithBrowserOptions(
                                                          toLaunch);
                                                    }),
                                                    child: Text(
                                                      data.url ?? '',
                                                      style: GoogleFonts.roboto(
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          fontSize: 14,
                                                          color: AppColors
                                                              .linkColor,
                                                          decorationColor: AppColors
                                                              .linkUnderlineColor,
                                                          decoration:
                                                              TextDecoration
                                                                  .underline),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            )
                                          : Container(),
                                    ],
                                  ).pOnly(left: 16, right: 16),
                                  UiHelper.verticalSpace(height: 11),
                                  Container(
                                      width: double.infinity,
                                      color: const Color(0xff000000),
                                      padding: const EdgeInsets.only(
                                          top: 8,
                                          left: 18,
                                          right: 20,
                                          bottom: 2),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              InkWell(
                                                onTap: () async {
                                                  Map<String, dynamic>
                                                      hitLikeData;

                                                  if (data.actions != null &&
                                                      data.actions!.isLoved != null &&
                                                      data.actions!.isLoved!) {
                                                    hitLikeData = {
                                                      "post_id": data.id.toString(),
                                                      "action_type": "love",
                                                      "is_loved": false,
                                                      "type": "like"
                                                    };
                                                  } else {
                                                    hitLikeData = {
                                                      "post_id": data.id.toString(),
                                                      "action_type": "love",
                                                      "is_loved": true,
                                                      "type": "like"
                                                    };
                                                  }
                                                  hitLikeApi(hitLikeData);
                                                  loader(context);
                                                },
                                                child: Column(
                                                  children: [
                                                    UiHelper.verticalSpace(
                                                        height: 2),
                                                    // _getCountAccToEmoji(
                                                    //     data,
                                                    //     type: 'love'),
                                                    getCurrentReactionImage(
                                                        data),
                                                    UiHelper.verticalSpace(
                                                        height: 4),
                                                    smallText12(
                                                        context,
                                                        _getCountAccToEmoji(
                                                            data,
                                                            type: 'love'),

                                                        /// postListData[index]['commentCount']
                                                        fontSize: 10),
                                                  ],
                                                ),
                                              ),
                                              UiHelper.horizontalSpace(
                                                  width: 26),
                                              InkWell(
                                                onTap: () async {
                                                  commentController.text = "";

                                                  await BlocProvider.of<
                                                              LiveLikeIronMenCubit>(
                                                          context)
                                                      .getAllComments(
                                                          postId: data.id
                                                              .toString())
                                                      .whenComplete(() async {
                                                    // if(state.status == LiveLikeIronMenStatus.getAllCommentsSuccess){
                                                    await viewAllCommentsBottomSheet(
                                                        context,
                                                        data.id.toString(),
                                                        state);
                                                    // }
                                                  });
                                                },
                                                child: Column(
                                                  children: [
                                                    UiHelper.verticalSpace(
                                                        height: 4),
                                                    state.status ==
                                                            LiveLikeIronMenStatus.getAllCommentsLoading
                                                        ? const Center(
                                                            child: SizedBox(
                                                                width: 20,
                                                                height: 20,
                                                                child:
                                                                    CircularProgressIndicator(
                                                                  color: AppColors
                                                                      .whiteColor,
                                                                )),
                                                          )
                                                        : customImageAsset(
                                                            imagePath: 'assets/images/comments.png',
                                                            height: 21,
                                                            width: 21),
                                                    UiHelper.verticalSpace(
                                                        height: 4),
                                                    smallText12(
                                                        context,
                                                        data.commentCount
                                                            .toString(),

                                                        /// postListData[index]['commentCount']
                                                        fontSize: 10),
                                                  ],
                                                ),
                                              ),
                                              UiHelper.horizontalSpace(
                                                  width: 26),
                                              MyInkWell(
                                                onTap: () async {
                                                  // String formattedDate = DateFormat('dd-MM-yyyy').format(data.updatedAt!);
                                                  /// converting
                                                  if (data.scheduleAt != null) {
                                                    int timestampInMilliseconds =
                                                        data.scheduleAt!
                                                            .millisecondsSinceEpoch;
                                                    sharePost(
                                                        postDateTimeStamp:
                                                            timestampInMilliseconds
                                                                .toString());
                                                  }

                                                  // Share.share('Check out this post: https://yourdomain.com/post/123');
                                                },
                                                child: Column(
                                                  children: [
                                                    UiHelper.verticalSpace(
                                                        height: 6),
                                                    customImageAsset(
                                                        imagePath:
                                                            'assets/images/share.png',
                                                        height: 20,
                                                        width: 25),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                          MyInkWell(
                                            onTap: () async {
                                              print('data.id??'
                                                  ':${data.id ?? ''}');
                                              if (data.isBookmarked == true) {
                                                BlocProvider.of<
                                                            LiveLikeIronMenCubit>(
                                                        context)
                                                    .removeBookmarkHomePageCall(
                                                        postId: data.id ?? '');
                                              } else {
                                                BlocProvider.of<
                                                            LiveLikeIronMenCubit>(
                                                        context)
                                                    .addBookmarkCall(
                                                        'devotional',
                                                        data.id ?? '');
                                              }

                                              //   loader(context);
                                            },
                                            child: state.status ==
                                                        LiveLikeIronMenStatus
                                                            .addBookMarkLoading ||
                                                    state.status ==
                                                        LiveLikeIronMenStatus
                                                            .removeBookmarkHomePageLoading
                                                ? const SizedBox(
                                                    height: 18,
                                                    width: 18,
                                                    child:
                                                        CircularProgressIndicator(
                                                      color: Color(0xFF0DA9AF),
                                                      strokeWidth: 2.5,
                                                    ))
                                                : Column(
                                                    children: [
                                                      UiHelper.verticalSpace(
                                                          height: 8),
                                                      //  customImageAsset(imagePath: 'assets/images/bookmarkWhite.png',color:Colors.pink,height: 20,width: 16),
                                                      data.isBookmarked == true
                                                          ? const Icon(
                                                              Icons.bookmark,
                                                              color:
                                                                  Colors.pink,
                                                              size: 27,
                                                            )
                                                          : const Icon(
                                                              Icons
                                                                  .bookmark_outline,
                                                              color:
                                                                  Colors.white,
                                                              size: 27,
                                                            ),
                                                    ],
                                                  ),
                                          ),
                                        ],
                                      )),
                                ],
                              );
                            },
                          ),
                        ),
                  UiHelper.verticalSpace(height: 60),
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
                  firstDay: DateTime.utc(2024, 01, 01),
                  lastDay: DateTime.now(),
                  focusedDay: _focusedDay,
                  calendarFormat: _calendarFormat,
                  selectedDayPredicate: (day) {
                    return isSameDay(_selectedDay, day);
                  },
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                      if (selectedDay != null) {
                        // getDailyDevotional1(selectedDate: selectedDay);
                        getData(selectedDate: selectedDay);
                      }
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
                  calendarStyle: CalendarStyle(
                    //     cellMargin : const EdgeInsets.all(6.0),
                    //   cellPadding : const EdgeInsets.all(0),
                    outsideDaysVisible: false,
                    defaultTextStyle: const TextStyle(color: Colors.white),
                    weekendTextStyle: const TextStyle(color: Colors.white),
                    todayDecoration: const BoxDecoration(
                      color: Colors.white24,
                      shape: BoxShape.circle,
                    ),
                    disabledTextStyle:
                        TextStyle(color: Colors.grey.withOpacity(0.5)),
                    selectedDecoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    selectedTextStyle: const TextStyle(color: Colors.black),
                    todayTextStyle: const TextStyle(color: Colors.black),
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

  void pushWelcomePage(BuildContext context) {
    // Pop all routes until you reach the root route
    // while (Navigator.of(context).canPop()) {
    //   Navigator.of(context).pop();
    // }
    //
    // // Push the LoginPage
    // pushScreen(
    //   context,
    //   screen: const Welcome(),
    //   pageTransitionAnimation: PageTransitionAnimation.cupertino,
    // );
    // Navigator.of(navigatorKey.currentState!.context).popUntil((route) => route.isFirst);

    Navigator.pushReplacement(navigatorKey.currentState!.context,
        MaterialPageRoute(builder: (_) => Welcome()));
  }

  Future<void> _refreshPage() async {
    // if(_selectedDay!=null){
    await getData(selectedDate: _selectedDay);
    // }else{
    //   await getData();
    // }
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

  String _getTime(DevotionalDetail data) {
    String time = "";
    if (data.createdAt != null) {
      // Get current time
      DateTime now = DateTime.now();
      // DateTime dateTime = DateFormat('yyyy-MM-dd HH:mm:ss').parse(data.createdAt!);

      // Calculate the difference
      Duration difference = now.difference(data.createdAt!);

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

  Widget getCurrentReactionImage(DevotionalDetail data) {
    // Widget widget = const Icon(Icons.thumb_up_off_alt_sharp,color: AppColors.whiteColor,);
    Widget widget = const Icon(
      Icons.favorite,
      color: AppColors.whiteColor,
    );

    if (data.actions == null) {
      widget = const Icon(Icons.favorite, color: AppColors.whiteColor);
    }
    /*else if(data.actions!.isLiked!=null && data.actions!.isLiked!){
      widget = customImageAsset(
          imagePath: 'assets/images/emoji_like.png',
          height: 22,
          width: 22);
    }*/
    else if (data.actions!.isLoved != null && data.actions!.isLoved!) {
      widget = customImageAsset(
          imagePath: 'assets/images/emoji_heart.png', height: 22, width: 22);
    }
    // else if(data.actions!.isHaha!=null && data.actions!.isHaha!){
    //   widget = customImageAsset(
    //       imagePath: 'assets/images/emoji_laugh.png',
    //       height: 22,
    //       width: 22);
    // }else if(data.actions!.isWow!=null && data.actions!.isWow!){
    //   widget = customImageAsset(
    //       imagePath: 'assets/images/emoji_wow.png',
    //       height: 22,
    //       width: 22);
    // }else if(data.actions!.isSad!=null && data.actions!.isSad!){
    //   widget = customImageAsset(
    //       imagePath: 'assets/images/emoji_cry.png',
    //       height: 22,
    //       width: 22);
    // }else if(data.actions!.isPray!=null && data.actions!.isPray!){
    //   widget = customImageAsset(
    //       imagePath: 'assets/images/emoji_pray.png',
    //       height: 22,
    //       width: 22);
    // }

    return widget;
  }

  String getCurrentReactionCount(DevotionalDetail data) {
    String count = "0";

    // if(data.actions!=null && data.actions!.isLoved!=null && data.actions!.isLoved!){
    if (data.actionCount != null && data.actionCount!.loveCount != null) {
      count = data.actionCount!.loveCount.toString();
    }
    // }

    // if(data.actions==null || data.actionCount==null){
    //   count = "0";
    // }else if(data.actions!.isLiked!=null && data.actions!.isLiked!){
    //   if(data.actionCount!=null && data.actionCount!.likesCount!=null){
    //     count = data.actionCount!.likesCount.toString();
    //   }
    // }else if(data.actions!.isLoved!=null && data.actions!.isLoved!){
    //   if(data.actionCount!=null && data.actionCount!.loveCount!=null){
    //     count = data.actionCount!.loveCount.toString();
    //   }
    // }
    // else if(data.actions!.isHaha!=null && data.actions!.isHaha!){
    //   if(data.actionCount!=null && data.actionCount!.hahaCount!=null){
    //     count = data.actionCount!.hahaCount.toString();
    //   }
    // }else if(data.actions!.isWow!=null && data.actions!.isWow!){
    //   if(data.actionCount!=null && data.actionCount!.wowCount!=null){
    //     count = data.actionCount!.wowCount.toString();
    //   }
    // }else if(data.actions!.isSad!=null && data.actions!.isSad!){
    //   if(data.actionCount!=null && data.actionCount!.sadCount!=null){
    //     count = data.actionCount!.sadCount.toString();
    //   }
    // }else if(data.actions!.isPray!=null && data.actions!.isPray!){
    //   if(data.actionCount!=null && data.actionCount!.prayCount!=null){
    //     count = data.actionCount!.prayCount.toString();
    //   }
    // }

    return count;
  }

  String _getCreditName(DevotionalDetail data) {
    String creditName = "Admin";
    if (data.postedBy != null &&
        data.postedBy!.firstName!.isNotEmptyAndNotNull &&
        data.postedBy!.firstName!.isNotEmptyAndNotNull) {
      creditName = data.postedBy!.firstName.toString();
      if (data.postedBy != null &&
          data.postedBy!.lastName!.isNotEmptyAndNotNull &&
          data.postedBy!.lastName!.isNotEmptyAndNotNull) {
        creditName = "${data.postedBy!.firstName!} ${data.postedBy!.lastName!}";
      }
    }
    return creditName;
  }

  Future<void> viewAllCommentsBottomSheet(
      BuildContext context, String postId, LiveLikeIronMenState state) {
    //  OnlyAsianState state = BlocProvider.of<OnlyAsianCubit>(context).state;
    //  if (state is TemplateSuccess) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      useRootNavigator: true,
      isScrollControlled: true,
      // This is important for dynamic height
      builder: (context) {
        print("commentlist inside bottomsheet = $commentList");
        return DevotionalCommentBottomSheetContent(
            commentList: commentList, postId: postId, dataList: dataList,);
      },
    );
    // }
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

  String getDisplayName(CommentData commentData) {
    String displayName = "";

    if (commentData.userId != null &&
        commentData.userId!.firstName != null &&
        commentData.userId!.firstName!.isNotEmpty) {
      displayName = commentData.userId!.firstName!.toString();
    }
    return displayName;
  }

  Widget _getReactionImageAndCount(
      {required String imagePath, required String count}) {
    return Column(
      children: [
        customImageAsset(
            // imagePath: 'assets/images/emoji_laugh.png',
            imagePath: imagePath,
            height: 25,
            width: 25),
        smallText12(context, count,
            fontSize: 10, textColor: AppColors.whiteColor),
      ],
    );
  }

  String _getCountAccToEmoji(DevotionalDetail data, {required String type}) {
    String totalCount = "0";
    if (data.actionCount != null) {
      if (type == 'like' && data.actionCount!.likesCount != null) {
        totalCount = data.actionCount!.likesCount.toString();
      } else if (type == "love" && data.actionCount!.loveCount != null) {
        totalCount = data.actionCount!.loveCount.toString();
      } else if (type == "haha" && data.actionCount!.hahaCount != null) {
        totalCount = data.actionCount!.hahaCount.toString();
      } else if (type == "wow" && data.actionCount!.wowCount != null) {
        totalCount = data.actionCount!.wowCount.toString();
      } else if (type == "sad" && data.actionCount!.sadCount != null) {
        totalCount = data.actionCount!.sadCount.toString();
      } else if (type == "pray" && data.actionCount!.prayCount != null) {
        totalCount = data.actionCount!.prayCount.toString();
      }
    }
    return totalCount;
  }

  String getSelectedDateDevotion() {
    String date = DateFormat.yMMMMd().format(DateTime.now());

    // String formattedDate = DateFormat.yMMMMd().format(DateTime.now());
    if (_selectedDay != null) {
      date = DateFormat.yMMMMd().format(_selectedDay!);
    }

    return date;
  }

  void sharePost({required String postDateTimeStamp}) {
    // log("");
    final String postUrl = 'http://livelikeiron.org/$postDateTimeStamp';
    print("inside sharepost timestamp = $postDateTimeStamp");

    try {
      Size size = MediaQuery.of(context).size;
      double screenWidth = size.width;
      double screenHeight = size.height;
      Share.share('Check out this post: $postUrl',
          sharePositionOrigin: Rect.fromLTWH(0, 0, screenWidth, screenHeight));
    } catch (e) {
      print('Error : $e');
    }

    // _launchUrl(postUrl);
  }

  Future<void> _launchUrl(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      throw 'Could not launch $url';
    }
  }
}
