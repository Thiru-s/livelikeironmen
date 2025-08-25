// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_overlay_loader/flutter_overlay_loader.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
// import 'package:live_like_iron_man_flutter/model/add_prayer_comment_response.dart';
// import 'package:live_like_iron_man_flutter/model/delete_prayer_comment_response.dart';
// import 'package:live_like_iron_man_flutter/model/get_all_bookmark_response.dart';
// import 'package:live_like_iron_man_flutter/model/get_all_comment_response.dart';
// import 'package:live_like_iron_man_flutter/model/get_all_prayer_comment_response.dart';
// import 'package:live_like_iron_man_flutter/model/get_prayer_bookmark_response.dart';
// import 'package:live_like_iron_man_flutter/model/getall_prayer_response.dart';
// import 'package:live_like_iron_man_flutter/model/hit_like_response.dart';
// import 'package:live_like_iron_man_flutter/model/remove_bookmark_response.dart';
// import 'package:live_like_iron_man_flutter/model/report_prayer_response.dart';
// import 'package:live_like_iron_man_flutter/screens/devotional/devotional_comment_bottomsheet_content.dart';
// import 'package:live_like_iron_man_flutter/screens/prayer_request/prayer_request_bottomsheet_content.dart';
// import 'package:live_like_iron_man_flutter/screens/profile/prayer_request_bottomsheet_content_bookmark.dart';
// import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
// import 'package:live_like_iron_man_flutter/utils/color.dart';
// import 'package:live_like_iron_man_flutter/utils/custom_readmore.dart';
// import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
// import 'package:live_like_iron_man_flutter/utils/strings.dart';
// import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:velocity_x/velocity_x.dart';
//
//
// class BookMark extends StatefulWidget {
//   const BookMark({super.key});
//
//   @override
//   State<BookMark> createState() => _BookMarkState();
// }
//
// class _BookMarkState extends State<BookMark> {
//
//   final List postListData = [
//     {
//       "time": "2hrs ago",
//       "title": "Christianity",
//       "content": "Christianity, major religion stemming from the life, teachings, and death of Jesus of Nazareth (the Christ, or the Anointed One of God) in the 1st century CE. It has become the largest of the world’s religions and, geographically, the most widely diffused of all faiths. It has a constituency of more than two billion believers. Its largest groups are the Roman Catholic Church, the Eastern Orthodox churches, and the Protestant churches.",
//       "credits": "Christianity",
//       "link": "https://www.britannica.com/topic/Christianity",
//       "image": "assets/images/post1.png",
//       "likeCount": "102",
//       "commentCount": "33"
//     },
//     {
//       "time": "4hrs ago",
//       "title": "Jesus Christ’s nature",
//       "content": "The collection of materials that are accepted as part of the Bible by a particular religious tradition or community is called a biblical canon. Believers in the Bible generally consider it to be a product of divine inspiration, but the way they understand what that means and interpret the text varies",
//       "credits": "Kuku",
//       "link": "https://kukufm.com/",
//       "image": "assets/images/post2.jpg",
//       "likeCount": "121",
//       "commentCount": "23"
//     },
//     {
//       "time": "6hrs ago",
//       "title": "The essence and identity of Christianity",
//       "content": "There are three major historical versions of the Hebrew Bible: the Septuagint, the Masoretic Text, and the Samaritan Pentateuch (which contains only the first five books). They are related but do not share the same paths of development. The Septuagint, or the LXX, is a translation of the Hebrew scriptures, and some related texts, into Koine Greek, and is believed to have been carried out by approximately seventy or seventy-two scribes",
//       "credits": "gaana",
//       "link": "https://gaana.com/playlist/sr-ynghx-musicgana",
//       "image": "assets/images/post3.jpg",
//       "likeCount": "32",
//       "commentCount": "11"
//     },
//     {
//       "time": "1day ago",
//       "title": "The Christian community and the world",
//       "content": "Lorem Ipsums simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley.Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard.",
//       "credits": "gaana",
//       "link": "https://gaana.com/playlist/sr-ynghx-musicgana",
//       "image": "assets/images/post4.jpg",
//       "likeCount": "39",
//       "commentCount": "2"
//     },
//     {
//       "time": "2day ago",
//       "title": "The church and Western states",
//       "content": "In the political vacuum that arose in the West because of the invasion by the German tribes, the Roman church was the single institution that preserved in its episcopal dioceses the Roman provincial arrangement. In its administration of justice the church largely depended upon the old imperial law and—in a period of legal and administrative chaos—was viewed as the only guarantor of order. ",
//       "credits": "Britannica",
//       "link": "https://www.britannica.com/topic/Christianity/The-history-of-church-and-state",
//       "image": "assets/images/post1.png",
//       "likeCount": "542",
//       "commentCount": "21"
//     },
//   ];
//
//   int bookMarkSelectedIndex = -1;
//
//   int selectedPrayerCommentIndex = -1;
//   List<CommentData> commentList = [];
//   List<PrayerCommentData> commentPrayerList = [];
//
//   Future<void> _launchInAppWithBrowserOptions(Uri url) async {
//     if (!await launchUrl(
//       url,
//       mode: LaunchMode.inAppBrowserView,
//       browserConfiguration: const BrowserConfiguration(showTitle: true),
//     )) {
//       throw Exception('Could not launch $url');
//     }
//   }
//
//   GetDevotionalBookmarkResponse getAllBookmarkResponse = GetDevotionalBookmarkResponse();
//   List<DevotionalBookmarkData> bookmarkList = [];
//   List<PrayerBookmarkData> prayerBookmarkDataList = [];
//
//   bool isDevotionalBookMarkSelected = true;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     getDevotionalData();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: AppColors.bgColor,
//         appBar: commonAppBar(
//           context: context,
//           data: "Bookmark",
//         ),
//         body: RefreshIndicator(
//           onRefresh: _onBookmarkRefresh,
//           child: SingleChildScrollView(
//             physics: const AlwaysScrollableScrollPhysics(),
//             child: Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                   child: Row(
//                     children: [
//                       Expanded(child: InkWell(
//                         onTap: () {
//                           setState(() {
//                             isDevotionalBookMarkSelected = true;
//                             getDevotionalData();
//                           });
//                         },
//                         child: Container(
//                           height: 40,
//                           decoration: BoxDecoration(
//                               color: isDevotionalBookMarkSelected
//                                   ? Colors.orange
//                                   : Colors.transparent,
//                               borderRadius: BorderRadius.circular(3)
//                           ),
//                           child: Center(
//                             child: largeText16(context, Strings.devotional),
//                           ),
//                         ),
//                       )),
//                       Expanded(child: InkWell(
//                         onTap: () {
//                           setState(() {
//                             isDevotionalBookMarkSelected = false;
//                             getPrayerBookmarkData();
//                           });
//                         },
//                         child: Container(
//                             height: 40,
//                             decoration: BoxDecoration(
//                                 color: !isDevotionalBookMarkSelected
//                                     ? Colors.orange
//                                     : Colors.transparent,
//                                 borderRadius: BorderRadius.circular(3)
//                             ),
//                             child: Center(child: largeText16(context,
//                                 Strings.prayerRequest))),
//                       )),
//                     ],
//                   ),
//                 ),
//                 isDevotionalBookMarkSelected ? BlocConsumer<
//                     LiveLikeIronMenCubit,
//                     LiveLikeIronMenState>(
//                   listener: (context, state) {
//                     if (state.status ==
//                         LiveLikeIronMenStatus.deleteDevotionalCommentSuccess) {
//                       print("loginsuccess");
//                       // DeletePrayerCommentResponse deletePrayerCommentResponse =
//                       // state.responseData?.response as DeletePrayerCommentResponse;
//
//                       getDevotionalData1();
//                     }
//
//                     if (state.status ==
//                         LiveLikeIronMenStatus.getDevotionalBookMarkSuccess) {
//                       print("loginsuccess");
//                       GetDevotionalBookmarkResponse getAllBookmarkResponse =
//                       state.responseData?.response as GetDevotionalBookmarkResponse;
//                       bookmarkList.clear();
//                       if (getAllBookmarkResponse.data != null &&
//                           getAllBookmarkResponse.data!.isNotEmpty) {
//                         bookmarkList.addAll(getAllBookmarkResponse.data!);
//                       }
//
//                       // showToast(
//                       //     context: context,rre
//                       //     message: getAllBookmarkResponse.message ?? "");
//                     }
//
//                     if (state.status ==
//                         LiveLikeIronMenStatus.getDevotionalBookMarkError) {
//                       print(state.errorData?.message);
//                       String message = state.errorData?.message ?? state.error ??
//                           "";
//                       showToast(context: context, message: message);
//                       if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
//                         AppConstants.moveToLoginScreen(context);
//                       }
//                     }
//
//                     if (state.status ==
//                         LiveLikeIronMenStatus.getDevotionalBookMarkSuccess1) {
//                       print("loginsuccess");
//                       GetDevotionalBookmarkResponse getAllBookmarkResponse =
//                       state.responseData?.response as GetDevotionalBookmarkResponse;
//                       bookmarkList.clear();
//                       if (getAllBookmarkResponse.data != null &&
//                           getAllBookmarkResponse.data!.isNotEmpty) {
//                         bookmarkList.addAll(getAllBookmarkResponse.data!);
//                       }
//
//                       // showToast(
//                       //     context: context,
//                       //     message: getAllBookmarkResponse.message ?? "");
//                     }
//
//                     if (state.status ==
//                         LiveLikeIronMenStatus.getDevotionalBookMarkError1) {
//                       print(state.errorData?.message);
//                       String message = state.errorData?.message ?? state.error ??
//                           "";
//                       showToast(context: context, message: message);
//                       if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
//                         AppConstants.moveToLoginScreen(context);
//                       }
//                     }
//
//
//                     if (state.status ==
//                         LiveLikeIronMenStatus.getAllCommentsSuccess) {
//                       GetAllCommentsResponse getAllCommentsResponse =
//                       state.responseData?.response as GetAllCommentsResponse;
//                       commentList.clear();
//                       if (getAllCommentsResponse.data != null &&
//                           getAllCommentsResponse.data!.isNotEmpty
//                           && getAllCommentsResponse.data!.first.comments != null &&
//                           getAllCommentsResponse.data!.first.comments!.isNotEmpty
//                       ) {
//                         commentList = getAllCommentsResponse.data!.first.comments!;
//                         setState(() {});
//                       }
//                     }
//
//                     if (state.status == LiveLikeIronMenStatus.getAllCommentsError) {
//                       print(state.errorData?.message);
//                       String message = state.errorData?.message ?? state.error ??
//                           "";
//                       // showToast(context: context, message: message);
//                       if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
//                         AppConstants.moveToLoginScreen(context);
//                       }
//                     }
//
//                     if (state.status ==
//                         LiveLikeIronMenStatus.removeBookmarkSuccess) {
//                       print("remove bookmark success");
//                       // RemoveBookmarkResponse removeBookmarkResponse =
//                       // state.responseData?.response as RemoveBookmarkResponse;
//                       //
//                       Loader.hide();
//                       // showToast(
//                       //     context: context,
//                       //     message: removeBookmarkResponse.message ?? "");
//                       getDevotionalData1();
//                     }
//
//                     if (state.status == LiveLikeIronMenStatus.removeBookmarkError) {
//                       print("remove bookmark error");
//                       String message = state.errorData?.message ?? state.error ??
//                           "";
//                       Loader.hide();
//                       showToast(context: context, message: message);
//                       if (message == AppConstants.yourAccountIsInactivated) {
//                         AppConstants.moveToLoginScreen(context);
//                       }
//                     }
//
//                     if (state.status == LiveLikeIronMenStatus.hitLikeSuccess1) {
//                       print("loginsuccess");
//                       HitLikeResponse hitLikeResponse =
//                       state.responseData?.response as HitLikeResponse;
//
//                       getDevotionalData1();
//                     }
//
//                     if (state.status == LiveLikeIronMenStatus.hitLikeError) {
//                       print(state.errorData?.message);
//                       String message = state.errorData?.message ?? state.error ??
//                           "";
//                       showToast(context: context, message: message);
//                       if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
//                         AppConstants.moveToLoginScreen(context);
//                       }
//                     }
//
//
//                     if (state.status == LiveLikeIronMenStatus.getAllCommentsError) {
//                       print(state.errorData?.message);
//                       String message = state.errorData?.message ?? state.error ??
//                           "";
//                       showToast(context: context, message: message);
//                       if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
//                         AppConstants.moveToLoginScreen(context);
//                       }
//                     }
//
//                     if (state.status == LiveLikeIronMenStatus.addCommentSuccess) {
//                       getDevotionalData1();
//                     }
//                     if (state.status == LiveLikeIronMenStatus.addCommentError) {
//                       String message = state.errorData?.message ?? state.error ??
//                           "";
//                       showToast(context: context, message: message);
//                       if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
//                         AppConstants.moveToLoginScreen(context);
//                       }
//                     }
//                     // icon: (state.status == LiveLikeIronMenStatus.addCommentPrayerLoading ||
//                     //                       state.status == LiveLikeIronMenStatus.editPrayerRequestCommentLoading)?
//                     if (state.status == LiveLikeIronMenStatus.addCommentPrayerSuccess1) {
//                       getPrayerBookmarkData1();
//                     }
//                     if (state.status == LiveLikeIronMenStatus.addCommentPrayerError1) {
//                       String message = state.errorData?.message ?? state.error ??
//                           "";
//                       showToast(context: context, message: message);
//                       if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
//                         AppConstants.moveToLoginScreen(context);
//                       }
//                     }
//                   },
//                   builder: (context, state) {
//                     if (state.status ==
//                         LiveLikeIronMenStatus.getDevotionalBookMarkLoading) {
//                       return Container(
//                           padding: EdgeInsets.only(top: (MediaQuery
//                               .of(context)
//                               .size
//                               .height / 2) - 100),
//                           child: const SizedBox(
//                             width: 30,
//                             height: 30,
//                             child: CircularProgressIndicator(
//                               color: AppColors.whiteColor,
//                             ),
//                           ));
//                     }
//
//                     // if (state.status == LiveLikeIronMenStatus.getDevotionalBookMarkSuccess
//                     // || state.status == LiveLikeIronMenStatus.getDevotionalBookMarkSuccess1) {
//                     return bookmarkList.isNotEmpty ? ListView.builder(
//                       shrinkWrap: true,
//                       itemCount: bookmarkList.length,
//                       physics: const NeverScrollableScrollPhysics(),
//                       scrollDirection: Axis.vertical,
//                       itemBuilder: (BuildContext context, int index) {
//                         final data = bookmarkList[index];
//                         return Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             UiHelper.verticalSpace(height: 12),
//                             // Row(
//                             //   children: [
//                             //     customImageAsset(imagePath: 'assets/images/adminLogo.png',height: 60,width: 60),
//                             //     UiHelper.horizontalSpace(width: 14),
//                             //     Expanded(
//                             //       child: Column(
//                             //         crossAxisAlignment: CrossAxisAlignment.start,
//                             //         mainAxisSize: MainAxisSize.min,
//                             //         children: [
//                             //           Flexible(child: largeText16(context, 'Live Like Iron Man',fontWeight: FontWeight.w700,maxLines: 2,overflow: TextOverflow.ellipsis)),
//                             //           // smallText12(context,_getTime(data),fontWeight: FontWeight.w500,fontSize: 10),
//                             //         ],
//                             //       ),
//                             //     ),
//                             //   ],
//                             // ).pOnly(left: 16,right: 16),
//                             UiHelper.verticalSpace(height: 14),
//                             // Image.asset(postListData[index]['image']),
//                             (data.bannerUrl != null  &&
//                                 data.bannerUrl!.isNotEmpty)?Padding(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 8.0),
//                               child: cachedImageFullHeight(
//                                   image: _getBannerImage(data) ?? '',
//                                   errorImage: "assets/images/post1.png"),
//                             ):Container(),
//                             // Center(
//                             //   child: CachedNetworkImage(
//                             //     imageUrl: _getBannerImage(data), // Replace with your
//                             //     placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
//                             //     // errorWidget: (context, url, error) => Icon(Icons.error),///assets/images/post1.png
//                             //     errorWidget: (context, url, error) => Image.asset("assets/images/post1.png"),///assets/images/post1.png
//                             //     // cacheKey: 'my_unique_cache_key', // Optional
//                             //     fadeInDuration: const Duration(seconds: 1),
//                             //     fadeInCurve: Curves.easeIn,
//                             //     // height: 200,
//                             //     // width: 200,
//                             //     fit: BoxFit.cover,
//                             //   ),
//                             // ),
//                             UiHelper.verticalSpace(height: 14),
//                             Column(crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 smallText12(context, _getTitle(data),
//                                     fontWeight: FontWeight.w700),
//                                 UiHelper.verticalSpace(height: 8),
//                                 //smallText12(context,_getDescription(data),fontSize:12,fontWeight: FontWeight.w400),
//                                 // ExpandableText(text:_getDescription(data)),
//                                 mediumText14(context, _getDescription(data)),
//                                 UiHelper.verticalSpace(height: 8),
//                                 Row(
//                                   children: [
//                                     Expanded(child: mediumText14(context,
//                                         'Author: ${data.author.toString()} ${data
//                                             .postedBy?.lastName ?? ''}',
//                                         fontWeight: FontWeight.w700)),
//                                   ],
//                                 ),
//                                 UiHelper.verticalSpace(height: 8),
//                                 // Row(
//                                 //   children: [
//                                 //      // Expanded(child: smallText12(context, 'Dig Deeper in Scriptures: ${data.sculpture.toString()}',fontWeight: FontWeight.w700)),
//                                 //     // Expanded(child: smallText12(context, 'Credits: "Christianity',fontWeight: FontWeight.w700)),
//                                 //   ],
//                                 // ),
//                                 (data.sculpture != null &&
//                                     data.sculpture!.isNotEmpty) ? Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     mediumText14(
//                                         context, 'Read the Scripture: ',
//                                         fontWeight: FontWeight.w700),
//                                     Expanded(
//                                       // child: MyInkWell(
//                                       //   onTap: () async =>
//                                       //       setState(() {
//                                       //         Uri uri = Uri.parse(addHttpIfNeeded(data.sculpture ?? ''));
//                                       //         String scheme = uri
//                                       //             .scheme; // Extract the scheme
//                                       //         String host = uri.host;
//                                       //         String path = uri.path;
//                                       //         final Uri toLaunch = Uri(
//                                       //             scheme: scheme,
//                                       //             host: host,
//                                       //             path: path);
//                                       //         //       _launched = _launchInAppWithBrowserOptions(toLaunch);
//                                       //         _launchInAppWithBrowserOptions(
//                                       //             toLaunch);
//                                       //       }),
//                                       //   child: Text(data.sculpture ?? '',
//                                       //     style: GoogleFonts.roboto(
//                                       //         fontWeight: FontWeight.w700,
//                                       //         fontSize: 12,
//                                       //         color: const Color(0xff6AB8FF)),
//                                       //   ),
//                                       // ),
//                                       child: HtmlWidget(
//                                           data.sculpture.toString(),
//                                           // "<div style = 'color:skyBlue'>$sculpture</div>",
//                                           textStyle: const TextStyle(
//                                               color: AppColors.linkColor,
//                                               decoration: TextDecoration.underline,
//                                               decorationColor: AppColors.linkUnderlineColor,
//                                               fontSize: 14),
//                                           onTapUrl: (url) {
//                                             Uri uri = Uri.parse(
//                                                 addHttpIfNeeded(url ?? ''));
//                                             String scheme = uri
//                                                 .scheme; // Extract the scheme
//                                             String host = uri.host;
//                                             String path = uri.path;
//                                             final Uri toLaunch = Uri(
//                                                 scheme: scheme,
//                                                 host: host,
//                                                 path: path);
//                                             // _launched = _launchInAppWithBrowserOptions(toLaunch);
//                                             _launchInAppWithBrowserOptions(
//                                                 toLaunch);
//                                             return true;
//                                           }
//                                       ),
//                                     ),
//                                   ],
//                                 ) : Container(),
//                                 Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     mediumText14(context, 'Author Website:  ',
//                                         fontWeight: FontWeight.w700),
//                                     Expanded(
//                                       child: MyInkWell(
//                                         onTap: () async =>
//                                             setState(() {
//                                               Uri uri = Uri.parse(
//                                                   addHttpIfNeeded(_getPostUrl(data) ?? ''));
//                                               // Uri uri = Uri.parse(
//                                               //     _getPostUrl(data));
//                                               String scheme = uri
//                                                   .scheme; // Extract the scheme
//                                               String host = uri.host;
//                                               String path = uri.path;
//                                               final Uri toLaunch = Uri(
//                                                   scheme: scheme,
//                                                   host: host,
//                                                   path: path);
//                                               //       _launched = _launchInAppWithBrowserOptions(toLaunch);
//                                               _launchInAppWithBrowserOptions(
//                                                   toLaunch);
//                                             }),
//                                         child: Text(_getPostUrl(data),
//                                           style: GoogleFonts.roboto(
//                                             fontWeight: FontWeight.w700,
//                                             fontSize: 14,
//                                             color: AppColors.linkColor,
//                                             decoration: TextDecoration.underline,
//                                             decorationColor: AppColors.linkUnderlineColor,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ).pOnly(left: 16, right: 16),
//                             UiHelper.verticalSpace(height: 11),
//                             Container(
//                                 width: double.infinity,
//                                 color: const Color(0xff000000),
//                                 padding: const EdgeInsets.only(
//                                     top: 8, left: 18, right: 20, bottom: 2),
//                                 child: Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   mainAxisAlignment: MainAxisAlignment
//                                       .spaceBetween,
//                                   children: [
//                                     Row(
//                                       crossAxisAlignment: CrossAxisAlignment
//                                           .start,
//                                       children: [
//                                         Theme(
//                                           data: Theme.of(context).copyWith(
//                                             cardColor: AppColors.whiteColor,
//                                             splashColor: Colors.transparent,
//                                             highlightColor: Colors.transparent,
//                                             splashFactory: NoSplash.splashFactory,
//                                             popupMenuTheme: const PopupMenuThemeData(
//                                                 elevation: 0),
//                                           ),
//                                           child: PopupMenuButton<String>(
//                                             padding: EdgeInsets.zero,
//                                             surfaceTintColor: Colors.white,
//                                             color: Colors.white,
//                                             shadowColor: Colors.black,
//                                             elevation: 8.0,
//                                             offset: const Offset(5, -55),
//                                             //BoxConstraints? constraints,
//                                             constraints: const BoxConstraints(
//                                                 minHeight: 50, maxHeight: 50),
//                                             shape: const RoundedRectangleBorder(
//                                               borderRadius: BorderRadius.all(
//                                                 Radius.circular(50.0),),
//                                             ),
//                                             icon: Column(
//                                               children: [
//                                                 // customImageAsset(
//                                                 //     imagePath: 'assets/images/like.png',
//                                                 //     height: 22,
//                                                 //     width: 22),
//                                                 getCurrentReactionImage(data),
//                                                 UiHelper.verticalSpace(height: 4),
//                                                 // smallText12(context,
//                                                 //     postListData[index]['likeCount'],
//                                                 //     fontSize: 10),
//                                                 smallText12(context,
//                                                     getCurrentReactionCount(data),
//                                                     fontSize: 10),
//                                               ],
//                                             ),
//                                             onSelected: (value) async {
//                                               Map<String, dynamic> hitLikeData;
//                                               if (value == "Option1") {
//                                                 if (data.action != null &&
//                                                     data.action!.isLiked !=
//                                                         null &&
//                                                     data.action!.isLiked!) {
//                                                   hitLikeData = {
//                                                     "post_id":
//                                                     data.adminPostId.toString(),
//                                                     "action_type": "like",
//                                                     "is_liked": false,
//                                                     "type": "like"
//                                                     // "comment_text":""
//                                                   };
//                                                 } else {
//                                                   hitLikeData = {
//                                                     "post_id":
//                                                     data.adminPostId.toString(),
//                                                     "action_type": "like",
//                                                     "is_liked": true,
//                                                     "type": "like"
//                                                     // "comment_text":""
//                                                   };
//                                                 }
//                                                 hitLikeApi(hitLikeData);
//                                               } else if (value == "Option2") {
//                                                 if (data.action != null &&
//                                                     data.action!.isLoved !=
//                                                         null &&
//                                                     data.action!.isLoved!) {
//                                                   hitLikeData = {
//                                                     "post_id":
//                                                     data.adminPostId.toString(),
//                                                     "action_type": "love",
//                                                     "is_loved": false,
//                                                     "type": "like"
//                                                     // "comment_text":""
//                                                   };
//                                                 } else {
//                                                   hitLikeData = {
//                                                     "post_id":
//                                                     data.adminPostId.toString(),
//                                                     "action_type": "love",
//                                                     "is_loved": true,
//                                                     "type": "like"
//                                                     // "comment_text":""
//                                                   };
//                                                 }
//                                                 hitLikeApi(hitLikeData);
//                                               }
//                                               else if (value == "Option6") {
//                                                 if (data.action != null &&
//                                                     data.action!.isPray != null &&
//                                                     data.action!.isPray!) {
//                                                   hitLikeData = {
//                                                     "post_id":
//                                                     data.adminPostId.toString(),
//                                                     "action_type": "pray",
//                                                     "is_pray": false,
//                                                     "type": "like"
//                                                     // "comment_text":""
//                                                   };
//                                                 } else {
//                                                   hitLikeData = {
//                                                     "post_id":
//                                                     data.adminPostId.toString(),
//                                                     "action_type": "pray",
//                                                     "is_pray": true,
//                                                     "type": "like"
//                                                     // "comment_text":""
//                                                   };
//                                                 }
//                                                 hitLikeApi(hitLikeData);
//                                               }
//                                             },
//                                             itemBuilder: (BuildContext context) {
//                                               return <PopupMenuEntry<String>>[
//                                                 PopupMenuItem<String>(
//                                                   value: 'Option1',
//                                                   padding: EdgeInsets.zero,
//                                                   child: Row(
//                                                     mainAxisSize: MainAxisSize
//                                                         .min,
//                                                     // Minimize the size of the Row
//                                                     crossAxisAlignment: CrossAxisAlignment
//                                                         .center,
//                                                     mainAxisAlignment: MainAxisAlignment
//                                                         .center,
//                                                     children: [
//                                                       const SizedBox(width: 14,),
//                                                       // MyInkWell(
//                                                       //   onTap: () async {
//                                                       //     Navigator.pop(
//                                                       //         context, 'Option1');
//                                                       //   },
//                                                       //   // child: customImageAsset(
//                                                       //   //     imagePath: 'assets/images/emoji_like.png',
//                                                       //   //     height: 25,
//                                                       //   //     width: 25)
//                                                       //   child: _getReactionImageAndCount(
//                                                       //       imagePath: 'assets/images/emoji_like.png',
//                                                       //       count: _getCountAccToEmoji(data,type: 'like')),
//                                                       // ),
//                                                       // const SizedBox(width: 8,),
//                                                       MyInkWell(
//                                                           onTap: () async {
//                                                             Navigator.pop(
//                                                                 context,
//                                                                 'Option2');
//                                                           },
//                                                           // child: customImageAsset(
//                                                           //     imagePath: 'assets/images/emoji_heart.png',
//                                                           //     height: 25,
//                                                           //     width: 25)
//                                                           child: _getReactionImageAndCount(
//                                                             imagePath: 'assets/images/emoji_heart.png',
//                                                             count: _getCountAccToEmoji(
//                                                                 data,
//                                                                 type: 'love'),)
//                                                       ),
//                                                       /*     const SizedBox(width: 8,),
//                                                 MyInkWell(
//                                                     onTap: () async {
//                                                       Navigator.pop(
//                                                           context, 'Option3');
//                                                     },
//                                                     child: _getReactionImageAndCount(
//                                                       imagePath: 'assets/images/emoji_laugh.png',
//                                                       count: _getCountAccToEmoji(data,type: 'haha'),
//                                                     )
//                                                 ),
//                                                 const SizedBox(width: 8,),
//                                                 MyInkWell(
//                                                     onTap: () async {
//                                                       Navigator.pop(
//                                                           context, 'Option4');
//                                                     },
//                                                     // child: customImageAsset(
//                                                     //     imagePath: 'assets/images/emoji_wow.png',
//                                                     //     height: 25,
//                                                     //     width: 25)
//                                                     child: _getReactionImageAndCount(
//                                                       imagePath: 'assets/images/emoji_wow.png',
//                                                       count: _getCountAccToEmoji(data,type: 'wow'),
//                                                     )
//                                                 ),
//                                                const SizedBox(width: 8,),
//                                                 MyInkWell(
//                                                     onTap: () async {
//                                                       Navigator.pop(
//                                                           context, 'Option5');
//                                                     },
//                                                     // child: customImageAsset(
//                                                     //     imagePath: 'assets/images/emoji_cry.png',
//                                                     //     height: 25,
//                                                     //     width: 25)
//                                                   child: _getReactionImageAndCount(
//                                                       imagePath: 'assets/images/emoji_cry.png',
//                                                       count: _getCountAccToEmoji(data,type: 'sad')),
//                                                 ),*/
//                                                       const SizedBox(width: 8,),
//                                                       // MyInkWell(
//                                                       //   onTap: () async {
//                                                       //     Navigator.pop(
//                                                       //         context, 'Option6');
//                                                       //   },
//                                                       //   // child: customImageAsset(
//                                                       //   //     imagePath: 'assets/images/emoji_pray.png',
//                                                       //   //     height: 25,
//                                                       //   //     width: 25)
//                                                       //   child: _getReactionImageAndCount(
//                                                       //       imagePath: 'assets/images/emoji_pray.png',
//                                                       //       count: _getCountAccToEmoji(data,type: 'pray')),
//                                                       // ),
//                                                     ],
//                                                   ).pOnly(bottom: 12),)
//                                               ];
//                                             },
//                                           ),
//                                         ),
//                                         UiHelper.horizontalSpace(width: 26),
//                                         InkWell(
//                                           onTap: () async {
//                                             // commentController.text = "";
//
//                                             setState(() {
//                                               bookMarkSelectedIndex =index;
//                                             });
//
//                                             await BlocProvider.of<
//                                                 LiveLikeIronMenCubit>(context)
//                                                 .getAllComments(
//                                                 postId: data.adminPostId
//                                                     .toString())
//                                                 .whenComplete(() async {
//                                               // if(state.status == LiveLikeIronMenStatus.getAllCommentsSuccess){
//                                               await viewAllCommentsBottomSheet(
//                                                   context,
//                                                   data.adminPostId.toString(),
//                                                   state);
//                                               // }
//
//                                             });
//                                           },
//                                           child: Column(
//                                             children: [
//                                               UiHelper.verticalSpace(height: 4),
//                                               (state.status ==
//                                                   LiveLikeIronMenStatus
//                                                       .getAllCommentsLoading && bookMarkSelectedIndex==index) ?
//                                               const SizedBox(
//                                                   width: 20,
//                                                   height: 20,
//                                                   child: CircularProgressIndicator(
//                                                     color: AppColors.whiteColor,
//                                                   ))
//                                                   : customImageAsset(
//                                                   imagePath: 'assets/images/comments.png',
//                                                   height: 21,
//                                                   width: 21),
//                                               UiHelper.verticalSpace(height: 4),
//                                               smallText12(context,
//                                                   data.commentsCount.toString(),
//
//                                                   /// postListData[index]['commentCount']
//                                                   fontSize: 10),
//                                             ],
//                                           ),
//                                         ),
//                                         UiHelper.horizontalSpace(width: 26),
//                                         Column(
//                                           children: [
//                                             UiHelper.verticalSpace(height: 6),
//                                             customImageAsset(
//                                                 imagePath: 'assets/images/share.png',
//                                                 height: 20,
//                                                 width: 25),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                     MyInkWell(
//                                       onTap: () async {
//                                         print('data.id??'':${data.adminPostId ??
//                                             ''}');
//                                         BlocProvider.of<LiveLikeIronMenCubit>(
//                                             context)
//                                             .removeBookmark(
//                                             postId: data.adminPostId ?? '')
//                                             .whenComplete(() {
//                                           // getDevotionalData1();
//                                         });
//
//
//                                         loader(context);
//                                       },
//                                       child: /*state.status ==
//                                           LiveLikeIronMenStatus
//                                               .removeBookmarkLoading ?
//                                       const SizedBox(height: 18,
//                                           width: 18,
//                                           child: CircularProgressIndicator(
//                                             color: Color(0xFF0DA9AF),
//                                             strokeWidth: 2.5,)) :*/
//                                       Column(
//                                         children: [
//                                           UiHelper.verticalSpace(height: 8),
//                                           //  customImageAsset(imagePath: 'assets/images/bookmarkWhite.png',color:Colors.pink,height: 20,width: 16),
//                                           // data.isBookmarked == true ?
//                                           const Icon(
//                                             Icons.bookmark, color: Colors.pink,
//                                             size: 27,)
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 )),
//
//                           ],
//                         );
//                       },
//                     ) : Container(
//                       padding: EdgeInsets.only(top: (MediaQuery
//                           .of(context)
//                           .size
//                           .height / 2) - 100),
//                       alignment: Alignment.center,
//                       child: mediumText14(context, Strings.noDataFound),
//                     );
//                     // }
//                     //
//                     // return Container();
//                   },
//                 ) :
//                 BlocConsumer<LiveLikeIronMenCubit, LiveLikeIronMenState>(
//                   listener: (context, state) {
//                     print('state:${state.status}');
//                     if (state.status ==
//                         LiveLikeIronMenStatus.getPrayerBookMarkSuccess) {
//                       GetPrayerBookmarkResponse getPrayerBookmarkResponse =
//                       state.responseData?.response as GetPrayerBookmarkResponse;
//                       prayerBookmarkDataList.clear();
//                       if (getPrayerBookmarkResponse.data != null &&
//                           getPrayerBookmarkResponse.data!.isNotEmpty) {
//                         prayerBookmarkDataList.addAll(
//                             getPrayerBookmarkResponse.data!);
//                       }
//
//                       // showToast(
//                       //     context: context,
//                       //     message: getAllBookmarkResponse.message ?? "");
//                     }
//                     if (state.status ==
//                         LiveLikeIronMenStatus.getPrayerBookMarkError) {
//                       print(state.errorData?.message);
//                       String message = state.errorData?.message ?? state.error ??
//                           "";
//                       showToast(context: context, message: message);
//                       if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
//                         AppConstants.moveToLoginScreen(context);
//                       }
//                     }
//
//                     ///
//                     if (state.status ==
//                         LiveLikeIronMenStatus.getPrayerBookMarkSuccess1) {
//                       GetPrayerBookmarkResponse getPrayerBookmarkResponse =
//                       state.responseData?.response as GetPrayerBookmarkResponse;
//                       prayerBookmarkDataList.clear();
//                       if (getPrayerBookmarkResponse.data != null &&
//                           getPrayerBookmarkResponse.data!.isNotEmpty) {
//                         prayerBookmarkDataList.addAll(
//                             getPrayerBookmarkResponse.data!);
//                       }
//                     }
//
//                     if (state.status ==
//                         LiveLikeIronMenStatus.getPrayerBookMarkError1) {
//                       print(state.errorData?.message);
//                       String message = state.errorData?.message ?? state.error ??
//                           "";
//                       showToast(context: context, message: message);
//                       if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
//                         AppConstants.moveToLoginScreen(context);
//                       }
//                     }
//
//
//                     if (state.status == LiveLikeIronMenStatus.hitPrayerSuccess1) {
//                       Loader.hide();
//                       String? msg = state.responseData?.response ?? '';
//                       // UiHelper.toastMessage(msg ?? '');
//                       getPrayerBookmarkData1();
//                     }
//
//                     if (state.status == LiveLikeIronMenStatus.hitPrayerError1) {
//                       Loader.hide();
//                       print(state.errorData?.message);
//                       String message = state.errorData?.message ?? state.error ??
//                           "";
//                       showToast(message: message);
//                       if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
//                         AppConstants.moveToLoginScreen(context);
//                       }
//                     }
//
//                     if (state.status ==
//                         LiveLikeIronMenStatus.removePrayerBookmarkSuccess1) {
//                       print(state.errorData?.message);
//                       String message = state.errorData?.message ?? state.error ??
//                           "";
//                       print("remove prayer bookmark success1");
//                       // showToast(context: context, message: message);
//                       Loader.hide();
//                       getPrayerBookmarkData1();
//                     }
//
//                     if (state.status ==
//                         LiveLikeIronMenStatus.deletePrayerRequestCommentSuccess) {
//                       getPrayerBookmarkData1();
//                     }
//
//                     if (state.status ==
//                         LiveLikeIronMenStatus.removePrayerBookmarkError1) {
//                       Loader.hide();
//                       print(state.errorData?.message);
//                       String message = state.errorData?.message ?? state.error ??
//                           "";
//                       showToast(context: context, message: message);
//                       if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
//                         AppConstants.moveToLoginScreen(context);
//                       }
//                     }
//
//                     if (state.status ==
//                         LiveLikeIronMenStatus.getAllPrayerCommentsSuccess) {
//                       GetAllPrayerCommentResponse getAllPrayerCommentResponse =
//                       state.responseData?.response as GetAllPrayerCommentResponse;
//                       commentPrayerList.clear();
//                       if (getAllPrayerCommentResponse.data != null &&
//                           getAllPrayerCommentResponse.data!.isNotEmpty
//                           && getAllPrayerCommentResponse.data!.first.comments !=
//                               null &&
//                           getAllPrayerCommentResponse.data!.first.comments!
//                               .isNotEmpty
//                       ) {
//                         commentPrayerList =
//                         getAllPrayerCommentResponse.data!.first.comments!;
//                         setState(() {});
//                         // _showCommentsBottomSheet(context);
//                         // viewAllCommentsBottomSheet(
//                         //     context,
//                         //     bottomSheetPostId);
//                         // showToast(message: getAllCommentsResponse.message.toString());
//                       }
//                       // getPrayerBookmarkData1();
//                     }
//
//                     if (state.status == LiveLikeIronMenStatus.getAllPrayersError) {
//                       print(state.errorData?.message);
//                       String message = state.errorData?.message ?? state.error ??
//                           "";
//                       showToast(context: context, message: message);
//                       if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
//                         AppConstants.moveToLoginScreen(context);
//                       }
//                     }
//
//                     if (state.status ==
//                         LiveLikeIronMenStatus.addCommentPrayerSuccess1) {
//                       print("loginsuccess");
//                       AddPrayerCommentResponse addPrayerCommentResponse =
//                       state.responseData?.response as AddPrayerCommentResponse;
//
//                       // showToast(
//                       //     context: context,
//                       //     message: addPrayerCommentResponse.message ?? "");
//                       getPrayerBookmarkData1();
//                     }
//
//                     if (state.status ==
//                         LiveLikeIronMenStatus.addCommentPrayerError1) {
//                       print(state.errorData?.message);
//                       String message = state.errorData?.message ?? state.error ??
//                           "";
//                       showToast(context: context, message: message);
//                       if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
//                         AppConstants.moveToLoginScreen(context);
//                       }
//                     }
//                   },
//                   builder: (context, state) {
//                     if (state.status ==
//                         LiveLikeIronMenStatus.getPrayerBookMarkLoading) {
//                       return Container(
//                           padding: EdgeInsets.only(top: (MediaQuery
//                               .of(context)
//                               .size
//                               .height / 2) - 100),
//                           child: const SizedBox(
//                             width: 30,
//                             height: 30,
//                             child: CircularProgressIndicator(
//                               color: AppColors.whiteColor,
//                             ),
//                           ));
//                     }
//
//                     // if (state.status == LiveLikeIronMenStatus.getPrayerBookMarkSuccess
//                     // || state.status == LiveLikeIronMenStatus.getPrayerBookMarkSuccess1) {
//
//                     return prayerBookmarkDataList.isNotEmpty ? ListView.builder(
//                       shrinkWrap: true,
//                       itemCount: prayerBookmarkDataList.length,
//                       physics: const NeverScrollableScrollPhysics(),
//                       scrollDirection: Axis.vertical,
//                       itemBuilder: (BuildContext context, int index) {
//                         return Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             UiHelper.verticalSpace(height: 20),
//                             Row(
//                               children: [
//                                 ClipOval(child: cachedImageWidget(
//                                     image: (prayerBookmarkDataList[index]
//                                         .isAnonymous != null &&
//                                         prayerBookmarkDataList[index]
//                                             .isAnonymous == true)
//                                         ? ""
//                                         : "${prayerBookmarkDataList[index]
//                                         .postedBy?.profileUrl ?? ''}")),
//                                 UiHelper.horizontalSpace(width: 14),
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       (prayerBookmarkDataList[index]
//                                           .isAnonymous != null &&
//                                           prayerBookmarkDataList[index]
//                                               .isAnonymous == false) ? Flexible(
//                                         child: largeText16(context,
//                                             '${prayerBookmarkDataList[index]
//                                                 .postedBy!.firstName ??
//                                                 ""} ${prayerBookmarkDataList[index]
//                                                 .postedBy!.lastName ?? ""}',
//                                             fontWeight: FontWeight.w700,
//                                             maxLines: 1,
//                                             overflow: TextOverflow.ellipsis),
//                                       ) : largeText16(context,
//                                           'Anonymous',
//                                           fontWeight: FontWeight.w700,
//                                           maxLines: 1,
//                                           overflow: TextOverflow.ellipsis),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ).pOnly(left: 16, right: 16),
//                             UiHelper.verticalSpace(height: 14),
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 largeText16(context,
//                                     prayerBookmarkDataList[index].title
//                                         .toString(), fontWeight: FontWeight.w700),
//                                 UiHelper.verticalSpace(height: 8),
//                                 //  smallText12(context, prayerBookmarkDataList[index].description.toString(), fontSize: 12, fontWeight: FontWeight.w400,),
//                                 ExpandableText(
//                                   text: prayerBookmarkDataList[index].description
//                                       .toString(),),
//                                 UiHelper.verticalSpace(height: 8),
//                               ],
//                             ).pOnly(left: 16, right: 16),
//                             UiHelper.verticalSpace(height: 14),
//                             Container(
//                                 width: double.infinity,
//                                 // color: const Color(0xff000000),
//                                 padding: const EdgeInsets.only(
//                                     top: 8, left: 18, right: 20, bottom: 8),
//                                 child: Row(
//                                   crossAxisAlignment: CrossAxisAlignment.center,
//                                   // mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Row(
//                                       children: [
//                                         MyInkWell(
//                                           onTap: () async {
//                                             BlocProvider.of<LiveLikeIronMenCubit>(
//                                                 context).hitPrayerCall1(
//                                                 prayerBookmarkDataList[index]
//                                                     .adminPostId ?? '',
//                                                 !(prayerBookmarkDataList[index]
//                                                     .isPrayed ?? false));
//                                             loader(context);
//                                           },
//                                           child: Column(
//                                             children: [
//                                               Container(
//                                                 height: 30, width: 30,
//                                                 decoration: BoxDecoration(
//                                                   color: prayerBookmarkDataList[index]
//                                                       .isPrayed == true ? Colors
//                                                       .pink : Colors.white,
//                                                   borderRadius: BorderRadius
//                                                       .circular(50),
//                                                 ),
//                                                 child: Padding(
//                                                   padding: const EdgeInsets.all(
//                                                       8.0),
//                                                   child: SvgPicture.asset(
//                                                     'assets/images/pray.svg',
//                                                     color: prayerBookmarkDataList[index]
//                                                         .isPrayed == true ? Colors
//                                                         .white : Colors.black,
//                                                     /* width: 20,height: 20,*/),
//                                                 ),
//                                               ),
//                                               UiHelper.verticalSpace(height: 1),
//                                               smallText12(context,
//                                                   "${prayerBookmarkDataList[index]
//                                                       .prayerCount
//                                                       .toString()} Prayers",
//                                                   //  "${prayerListData[index]['prayerCount']} Prayers",
//                                                   fontSize: 10),
//                                             ],
//                                           ),
//                                         ),
//                                         const SizedBox(width: 18,),
//                                         Column(
//                                           children: [
//                                             const SizedBox(height: 6,),
//                                             MyInkWell(
//                                               onTap: () async {
//                                                 setState(() {
//                                                   selectedPrayerCommentIndex = index;
//                                                 });
//                                                 await BlocProvider.of<
//                                                     LiveLikeIronMenCubit>(context)
//                                                     .getAllPrayerComments(
//                                                     postId: prayerBookmarkDataList[index]
//                                                         .adminPostId.toString())
//                                                     .whenComplete(() async {
//                                                   // if(state.status == LiveLikeIronMenStatus.getAllCommentsSuccess){
//                                                   await viewAllPrayerCommentsBottomSheet(
//                                                       context,
//                                                       prayerBookmarkDataList[index]
//                                                           .adminPostId.toString(),
//                                                       state);
//                                                   // }
//
//                                                 });
//                                               },
//                                               child: (state.status ==
//                                                   LiveLikeIronMenStatus
//                                                       .getAllPrayerCommentsLoading
//                                                   && selectedPrayerCommentIndex == index)
//                                                   ? const Center(child: SizedBox(
//                                                   height: 20,
//                                                   width: 20,
//                                                   child: CircularProgressIndicator(
//                                                     color: Colors.pink,
//                                                     strokeWidth: 1.6,)))
//                                                   :  customImageAsset(
//                                                   imagePath: 'assets/images/comments.png',
//                                                   height: 25,
//                                                   width: 25),
//                                             ),
//                                             const SizedBox(height: 8,),
//                                             smallText12(context,
//                                                 '${prayerBookmarkDataList[index]
//                                                     .commentsCount
//                                                     .toString()} Comment',
//                                                 fontSize: 10),
//                                           ],
//                                         ),
//                                         const SizedBox(width: 18,),
//                                         Column(
//                                           children: [
//                                             const SizedBox(height: 6,),
//                                             MyInkWell(
//                                                 onTap: () async {
//
//
//                                                   BlocProvider.of<
//                                                       LiveLikeIronMenCubit>(
//                                                       context)
//                                                       .removePrayerBookmark1(
//                                                       postId: prayerBookmarkDataList[index]
//                                                           .adminPostId.toString())
//                                                       .whenComplete(() {
//                                                     // getPrayerBookmarkData1();
//                                                   });
//                                                   loader(context);
//                                                 },
//                                                 child:  const Icon(
//                                                   Icons.bookmark,
//                                                   color: Colors.pink,
//                                                   size: 27,)),
//                                             const SizedBox(height: 8,),
//                                             smallText12(context, 'Bookmark',
//                                                 fontSize: 10),
//                                           ],
//                                         ),
//                                         const SizedBox(width: 18,),
//                                         // Column(
//                                         //   children: [
//                                         //     const SizedBox(height: 6,),
//                                         //     MyInkWell(
//                                         //       onTap: () async {
//                                         //         BlocProvider.of<
//                                         //             LiveLikeIronMenCubit>(context)
//                                         //             .reportPrayerCall(
//                                         //             prayerBookmarkDataList[index]
//                                         //                 .adminPostId ?? '');
//                                         //         // loader(context);
//                                         //       },
//                                         //       child: const Icon(
//                                         //         Icons
//                                         //             .report_gmailerrorred_outlined,
//                                         //         color: AppColors.whiteColor,
//                                         //         size: 25,),
//                                         //     ),
//                                         //     const SizedBox(height: 8,),
//                                         //     smallText12(
//                                         //         context, 'Report', fontSize: 10),
//                                         //   ],
//                                         // ),
//                                       ],
//                                     ),
//                                   ],
//                                 )),
//                             const Divider(thickness: 0.5,),
//                           ],
//                         );
//                       },
//                     ) : Container(
//                       padding: EdgeInsets.only(top: (MediaQuery
//                           .of(context)
//                           .size
//                           .height / 2) - 100),
//                       alignment: Alignment.center,
//                       child: mediumText14(context, Strings.noDataFound),
//                     );
//                     // }
//                     // return Container();
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   void getDevotionalData() {
//     AppConstants.isInternetConnected().then((value) {
//       if (value) {
//         BlocProvider.of<LiveLikeIronMenCubit>(context)
//             .getDevotionalBookmark();
//       } else {
//         showToast(message: Strings.noInternetConnection);
//       }
//     });
//   }
//
//
//   void getDevotionalData1() {
//     AppConstants.isInternetConnected().then((value) {
//       if (value) {
//         BlocProvider.of<LiveLikeIronMenCubit>(context)
//             .getDevotionalBookmark1();
//       } else {
//         showToast(message: Strings.noInternetConnection);
//       }
//     });
//   }
//
//   // String _getTime(BookmarkData data) {
//   //   String time = "";
//   //   if (data.bookmarkDetails!=null && data.bookmarkDetails!.createdAt != null) {
//   //     // Get current time
//   //     DateTime now = DateTime.now();
//   //
//   //     // Calculate the difference
//   //     Duration difference = now.difference(data.bookmarkDetails!.createdAt!);
//   //
//   //     // Extract hours and minutes
//   //     int hoursAgo = difference.inHours;
//   //     int minutesAgo = difference.inMinutes % 60;
//   //     if (hoursAgo < 0 || hoursAgo == 0) {
//   //       time = "$minutesAgo minutes ago";
//   //     } else if (hoursAgo > 0) {
//   //       time = "$hoursAgo hrs ago";
//   //     }
//   //
//   //   }
//   //
//   //   return time;
//   // }
//
//   String _getBannerImage(DevotionalBookmarkData data) {
//     String imageUrl = "";
//     if (data.bannerUrl != null  &&
//         data.bannerUrl!.isNotEmpty) {
//       imageUrl = data.bannerUrl.toString();
//     }
//
//     return imageUrl;
//   }
//
//   String _getTitle(DevotionalBookmarkData data) {
//     String title = "";
//     if (data.title != null && data.title != null && data.title!.isNotEmpty) {
//       title = data.title.toString();
//     }
//     return title;
//   }
//
//   String _getDescription(DevotionalBookmarkData data) {
//     String description = "";
//     if (data.description != null && data.description != null &&
//         data.description!.isNotEmpty) {
//       description = data.description.toString();
//     }
//     return description;
//   }
//
//   String _getPostUrl(DevotionalBookmarkData data) {
//     String url = "";
//     if (data.url != null && data.url!.isNotEmpty) {
//       url = data.url.toString();
//     }
//     return url;
//   }
//
//   viewAllCommentsBottomSheet(BuildContext context, String postId,
//       LiveLikeIronMenState state) {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.transparent,
//       useRootNavigator: true,
//       isScrollControlled: true,
//       // This is important for dynamic height
//       builder: (context) {
//         print("commentlist inside bottomsheet = $commentList");
//         return DevotionalCommentBottomSheetContent(
//             commentList: commentList, postId: postId);
//       },
//     );
//   }
//
//   viewAllPrayerCommentsBottomSheet(BuildContext context, String postId,
//       LiveLikeIronMenState state) {
//     return showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.transparent,
//       useRootNavigator: true,
//       isScrollControlled: true,
//       // This is important for dynamic height
//       builder: (context) {
//         print("commentlist inside bottomsheet = $commentList");
//         return PrayerRequestBottomSheetContentBookmark(
//             commentList: commentPrayerList, postId: postId);
//       },
//     );
//   }
//
//   Widget getCurrentReactionImage(DevotionalBookmarkData data) {
//     // Widget widget = const Icon(Icons.thumb_up_off_alt_sharp,color: AppColors.whiteColor,);
//     Widget widget = const Icon(Icons.favorite, color: AppColors.whiteColor,);
//     if (data.action == null) {
//       widget = const Icon(Icons.favorite, color: AppColors.whiteColor);
//     }
//     /*else if(data.action!.isLiked!=null && data.action!.isLiked!){
//       widget = customImageAsset(
//           imagePath: 'assets/images/emoji_like.png',
//           height: 22,
//           width: 22);
//     }*/ else if (data.action != null && data.action!.isLoved != null &&
//         data.action!.isLoved!) {
//       widget = customImageAsset(
//           imagePath: 'assets/images/emoji_heart.png',
//           height: 22,
//           width: 22);
//     }
//     /*else if(data.action!.isHaha!=null && data.action!.isHaha!){
//       widget = customImageAsset(
//           imagePath: 'assets/images/emoji_laugh.png',
//           height: 22,
//           width: 22);
//     }else if(data.action!.isWow!=null && data.action!.isWow!){
//       widget = customImageAsset(
//           imagePath: 'assets/images/emoji_wow.png',
//           height: 22,
//           width: 22);
//     }else if(data.action!.isSad!=null && data.action!.isSad!){
//       widget = customImageAsset(
//           imagePath: 'assets/images/emoji_cry.png',
//           height: 22,
//           width: 22);
//     }else if(data.action!.isPray!=null && data.action!.isPray!){
//       widget = customImageAsset(
//           imagePath: 'assets/images/emoji_pray.png',
//           height: 22,
//           width: 22);
//     }*/
//
//     return widget;
//   }
//
//   String getCurrentReactionCount(DevotionalBookmarkData data) {
//     String count = "0";
//
//     if (data.actionCount != null && data.actionCount!.loveCount != null) {
//       count = data.actionCount!.loveCount.toString();
//     }
//
//     // if(data.action==null || data.actionCount==null){
//     //   count = "0";
//     // }else if(data.action!=null && data.action!.isLiked!=null && data.action!.isLiked!){
//     //   if(data.actionCount!=null && data.actionCount!.likesCount!=null){
//     //     count = data.actionCount!.likesCount.toString();
//     //   }
//     // }else if(data.action!=null && data.action!.isLoved!=null && data.action!.isLoved!){
//     //   if(data.actionCount!=null && data.actionCount!.loveCount!=null){
//     //     count = data.actionCount!.loveCount.toString();
//     //   }
//     // }else if(data.action!=null && data.action!.isHaha!=null && data.action!.isHaha!){
//     //   if(data.actionCount!=null && data.actionCount!.hahaCount!=null){
//     //     count = data.actionCount!.hahaCount.toString();
//     //   }
//     // }else if(data.action!=null && data.action!.isWow!=null && data.action!.isWow!){
//     //   if(data.actionCount!=null && data.actionCount!.wowCount!=null){
//     //     count = data.actionCount!.wowCount.toString();
//     //   }
//     // }else if(data.action!=null && data.action!.isSad!=null && data.action!.isSad!){
//     //   if(data.actionCount!=null && data.actionCount!.sadCount!=null){
//     //     count = data.actionCount!.sadCount.toString();
//     //   }
//     // }else if(data.action!=null && data.action!.isPray!=null && data.action!.isPray!){
//     //   if(data.actionCount!=null && data.actionCount!.prayCount!=null){
//     //     count = data.actionCount!.prayCount.toString();
//     //   }
//     // }
//
//     return count;
//   }
//
//   void hitLikeApi(Map<String, dynamic> hitLikeData) {
//     AppConstants.isInternetConnected().then((value) async {
//       if (value) {
//         await BlocProvider.of<LiveLikeIronMenCubit>(context)
//             .hitLikeOrUnlike1(hitLikeData);
//       } else {
//         showToast(message: Strings.noInternetConnection);
//       }
//     });
//   }
//
//   Widget _getReactionImageAndCount(
//       {required String imagePath, required String count}) {
//     return Column(
//       children: [
//         customImageAsset(
//           // imagePath: 'assets/images/emoji_laugh.png',
//             imagePath: imagePath,
//             height: 25,
//             width: 25),
//         smallText12(context,
//             count,
//             fontSize: 10, textColor: AppColors.blackColor),
//
//       ],
//     );
//   }
//
//   String _getCountAccToEmoji(DevotionalBookmarkData data,
//       {required String type}) {
//     String totalCount = "0";
//     if (data.actionCount != null) {
//       if (type == 'like' && data.actionCount!.likesCount != null) {
//         totalCount = data.actionCount!.likesCount.toString();
//       } else if (type == "love" && data.actionCount!.loveCount != null) {
//         totalCount = data.actionCount!.loveCount.toString();
//       } else if (type == "haha" && data.actionCount!.hahaCount != null) {
//         totalCount = data.actionCount!.hahaCount.toString();
//       } else if (type == "wow" && data.actionCount!.wowCount != null) {
//         totalCount = data.actionCount!.wowCount.toString();
//       } else if (type == "sad" && data.actionCount!.sadCount != null) {
//         totalCount = data.actionCount!.sadCount.toString();
//       } else if (type == "pray" && data.actionCount!.prayCount != null) {
//         totalCount = data.actionCount!.prayCount.toString();
//       }
//     }
//     return totalCount;
//   }
//
//   void getPrayerBookmarkData() {
//     AppConstants.isInternetConnected().then((value) {
//       if (value) {
//         BlocProvider.of<LiveLikeIronMenCubit>(context)
//             .getAllPrayerBookmark();
//       } else {
//         showToast(message: Strings.noInternetConnection);
//       }
//     });
//   }
//
//   void getPrayerBookmarkData1() {
//     AppConstants.isInternetConnected().then((value) {
//       if (value) {
//         BlocProvider.of<LiveLikeIronMenCubit>(context)
//             .getAllPrayerBookmark1();
//       } else {
//         showToast(message: Strings.noInternetConnection);
//       }
//     });
//   }
//
//   Future<void> _onDevotionalBookmarkRefresh() async{
//     getDevotionalData();
//   }
//
//   Future<void> _onBookmarkRefresh() async{
//     if(isDevotionalBookMarkSelected){
//       getDevotionalData();
//     }else{
//       getPrayerBookmarkData();
//     }
//   }
// }
