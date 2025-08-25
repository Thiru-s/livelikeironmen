import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_overlay_loader/flutter_overlay_loader.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/delete_devotion_response.dart';
import 'package:live_like_iron_man_flutter/model/submit_devotion_response.dart';
import 'package:live_like_iron_man_flutter/screens/devotional/add_edit_devotional_content.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_navigator.dart';
import 'package:live_like_iron_man_flutter/utils/custom_readmore.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/shared_preference.dart';
import 'package:live_like_iron_man_flutter/utils/strings.dart';
import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:velocity_x/velocity_x.dart';


// Thiru
class SubmitDevotional extends StatefulWidget {
  const SubmitDevotional({super.key});

  @override
  State<SubmitDevotional> createState() => _SubmitDevotionalState();
}

class _SubmitDevotionalState extends State<SubmitDevotional> {
  final List postListData = [
    {"userName":"Joseph","profileImage":"assets/images/user3.png","status":"Approved","time": "2hrs ago","title":"Christianity","content":"Christianity, major religion stemming from the life, teachings, and death of Jesus of Nazareth (the Christ, or the Anointed One of God) in the 1st century CE. It has become the largest of the world’s religions and, geographically, the most widely diffused of all faiths. It has a constituency of more than two billion believers. Its largest groups are the Roman Catholic Church, the Eastern Orthodox churches, and the Protestant churches.","credits":"Britannica","link":"https://www.britannica.com/topic/Christianity","image":"assets/images/post1.png","likeCount":"102","commentCount":"33"},
    {"userName":"Joseph","profileImage":"assets/images/user3.png","status":"Rejected","time": "4hrs ago","title":"Jesus Christ’s nature","content":"The collection of materials that are accepted as part of the Bible by a particular religious tradition or community is called a biblical canon. Believers in the Bible generally consider it to be a product of divine inspiration, but the way they understand what that means and interpret the text varies","credits":"Kuku","link":"https://kukufm.com/","image":"assets/images/post2.jpg","likeCount":"121","commentCount":"23"},
    {"userName":"Joseph","profileImage":"assets/images/user3.png","status":"Approved","time": "6hrs ago","title":"The essence and identity of Christianity","content":"There are three major historical versions of the Hebrew Bible: the Septuagint, the Masoretic Text, and the Samaritan Pentateuch (which contains only the first five books). They are related but do not share the same paths of development. The Septuagint, or the LXX, is a translation of the Hebrew scriptures, and some related texts, into Koine Greek, and is believed to have been carried out by approximately seventy or seventy-two scribes","credits":"gaana","link":"https://gaana.com/playlist/sr-ynghx-musicgana","image":"assets/images/post3.jpg","likeCount":"32","commentCount":"11"},
    {"userName":"Joseph","profileImage":"assets/images/user3.png","status":"Approved","time": "1day ago","title":"The Christian community and the world","content":"Lorem Ipsums simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley.Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard.","credits":"gaana","link":"https://gaana.com/playlist/sr-ynghx-musicgana","image":"assets/images/post4.jpg","likeCount":"39","commentCount":"2"},
    {"userName":"Joseph","profileImage":"assets/images/user3.png","status":"Rejected","time": "2day ago","title":"The church and Western states","content":"In the political vacuum that arose in the West because of the invasion by the German tribes, the Roman church was the single institution that preserved in its episcopal dioceses the Roman provincial arrangement. In its administration of justice the church largely depended upon the old imperial law and—in a period of legal and administrative chaos—was viewed as the only guarantor of order. ","credits":"Britannica","link":"https://www.britannica.com/topic/Christianity/The-history-of-church-and-state","image":"assets/images/post1.png","likeCount":"542","commentCount":"21"},
  ];
  String firstName = "";
  String lastName = "";
  String profileImageUrl ="";
  Future<void> _launchInAppWithBrowserOptions(Uri url) async {
    if (!await launchUrl(
      url,
      mode: LaunchMode.inAppBrowserView,
      browserConfiguration: const BrowserConfiguration(showTitle: true),
    )) {
      throw Exception('Could not launch $url');
    }
  }

  List<SubmittedDevotionData> submittedDevotionList = [];

  @override
  void initState() {
    // TODO: implement initState
    getSubmittedDevotionData();
    getStoredValue();
    super.initState();
  }
  Future<void> getStoredValue() async {
    firstName = PreferenceManager.getStringValue(key: "firstName") ?? '';
    lastName = PreferenceManager.getStringValue(key: "lastname") ?? '';
    profileImageUrl = PreferenceManager.getStringValue(key: 'profileImageUrl') ?? "";
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: commonAppBar(
        context: context,
        data: "Submit Devotionals",
        actions: [
          MyInkWell(
            onTap: () async{
              CustomNavigator.push(context: context, screen: const AddOrEditDevotionalContent());
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Image.asset(
                "assets/images/add.png",
                height: 29,
                width: 29,
              ),
            ),
          ),
        ],
      ),
      body: BlocConsumer<LiveLikeIronMenCubit,LiveLikeIronMenState>(
        listener: (context,state){
          if (state.status == LiveLikeIronMenStatus.getSubmittedDevotionSuccess) {
            print("loginsuccess");
            GetSubmitDevotionResponse getSubmitDevotionResponse =
            state.responseData?.response as GetSubmitDevotionResponse;
            submittedDevotionList.clear();
            if (getSubmitDevotionResponse.data != null && getSubmitDevotionResponse.data!.isNotEmpty) {
              submittedDevotionList = getSubmitDevotionResponse.data!;
            }

            // showToast(
            //     context: context,
            //     message: getSubmitDevotionResponse.message ?? "");
          }

          if (state.status == LiveLikeIronMenStatus.getSubmittedDevotionError) {
            print(state.errorData?.message);
            String message = state.errorData?.message ?? state.error ?? "";
            showToast(context: context, message: message);
            if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
              AppConstants.moveToLoginScreen(context);
            }
          }

          if (state.status == LiveLikeIronMenStatus.getSubmittedDevotionSuccess1) {
            print("loginsuccess");
            GetSubmitDevotionResponse getSubmitDevotionResponse =
            state.responseData?.response as GetSubmitDevotionResponse;
            submittedDevotionList.clear();
            if (getSubmitDevotionResponse.data != null && getSubmitDevotionResponse.data!.isNotEmpty) {
              submittedDevotionList = getSubmitDevotionResponse.data!;
            }
            setState(() {

            });
          }



          if(state.status == LiveLikeIronMenStatus.deleteDevotionSuccess){
            print(state.responseData?.response);
            DeleteDevotionResponse deleteDevotionResponse = state.responseData?.response as DeleteDevotionResponse;
            // Loader.hide();
            getSubmittedDevotionData1();
            showToast(message: deleteDevotionResponse.message.toString());
          }

          if (state.status == LiveLikeIronMenStatus.deleteDevotionError) {
            print(state.errorData?.message);
            String message = state.errorData?.message ?? state.error ?? "";
            showToast(context: context, message: message);
            if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
              AppConstants.moveToLoginScreen(context);
            }
          }
        },
        builder: (context,state){
          if (state.status == LiveLikeIronMenStatus.getSubmittedDevotionLoading) {
            return const Center(child: CircularProgressIndicator(color: AppColors.whiteColor,));
          }

          if(state.status == LiveLikeIronMenStatus.getSubmittedDevotionError){
            return Center(
              child: mediumText14(context, Strings.somethingWentWrong),
            );
          }

          // if(state.status == LiveLikeIronMenStatus.getSubmittedDevotionSuccess){
            return submittedDevotionList.isNotEmpty?RefreshIndicator(
              onRefresh: _onRefresh,
              child: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                child: Column(
                  children: [
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: submittedDevotionList.length,
                      physics: const NeverScrollableScrollPhysics(),
                      scrollDirection: Axis.vertical,
                      itemBuilder: (BuildContext context, int index) {

                        final data = submittedDevotionList[index];
                        print("banner ulr = ${data.bannerUrl.toString()}");
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UiHelper.verticalSpace(height: 12),
                            Row(
                              children: [
                         //       customImageAsset(imagePath: postListData[index]['profileImage'],height: 60,width: 60),
                                ClipOval(child: cachedImageWidget(image: profileImageUrl??'',width: 65, height: 65)),
                                UiHelper.horizontalSpace(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Flexible(child: largeText16(context, firstName,fontWeight: FontWeight.w700,maxLines: 2,overflow: TextOverflow.ellipsis)),
                                      // smallText12(context, _getTime(data),fontWeight: FontWeight.w500,fontSize: 10).pOnly(left: 6),
                                      smallText12(context, data.createdAt!=null?AppConstants.getTime(data.createdAt!):"",fontWeight: FontWeight.w500,fontSize: 10).pOnly(left: 6),
                                    ],
                                  ),
                                ),


                                // mediumText14(context, postListData[index]['status'],textColor:postListData[index]['status']=="Approved"?const Color(0xff00EFA7):const Color(0xffFF1101),fontWeight: FontWeight.w500,),
                                // mediumText14(context, data.verifiedByAdmin.toString(),textColor:data.verifiedByAdmin.toString()=="Pending"?const Color(0xffFF1101):const Color(0xff00EFA7),fontWeight: FontWeight.w500,),
                                Column(
                                  children: [
                                    if(data.verifiedByAdmin.toString()=="Pending")
                                    Theme(
                                      data: Theme.of(context).copyWith(cardColor: AppColors.whiteColor,splashColor:Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        splashFactory: NoSplash.splashFactory,
                                        popupMenuTheme: const PopupMenuThemeData(elevation: 0),
                                      ),
                                      child: PopupMenuButton<String>(
                                        padding : EdgeInsets.zero,
                                        surfaceTintColor: Colors.white,
                                        color: Colors.white,
                                        shadowColor:Colors.black,
                                        elevation:8.0,
                                        offset: const Offset(-15, 30),
                                        constraints:const BoxConstraints(minHeight: 53,maxHeight: 103),
                                        shape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.all(Radius.circular(10.0),),
                                        ),
                                        icon: const Icon(Icons.more_horiz,color:AppColors.whiteColor,size: 28,),
                                        onSelected: (value) async {
                                          if(value== "edit"){
                                            pushScreen(context, withNavBar: false,
                                              screen:   AddOrEditDevotionalContent(screenType: AppConstants.editDevotionScreen,
                                                  devotionData : data
                                              ),
                                              pageTransitionAnimation: PageTransitionAnimation.cupertino,
                                            );
                                          }else if(value== "delete"){
                                            BlocProvider.of<LiveLikeIronMenCubit>(context).deleteDevotion(postId:data.id.toString());
                                            // loader(context);
                                          }
                                        },
                                        itemBuilder: (BuildContext context) {
                                          return <PopupMenuEntry<String>>[
                                            PopupMenuItem<String>(
                                                value: 'edit',
                                                child: Row(
                                                  children: [
                                                    UiHelper.horizontalSpace(width: 8),
                                                    customImageAsset(imagePath: 'assets/images/editblack.png',height:14,width: 14 ),
                                                    UiHelper.horizontalSpace(width: 14),
                                                    mediumText14(context, "Edit Devotion", textColor: AppColors.blackColor,),
                                                  ],
                                                )),
                                            PopupMenuItem<String>(
                                              value: 'delete',
                                              child: Row(
                                                children: [
                                                  UiHelper.horizontalSpace(width: 8),
                                                  customImageAsset(imagePath: 'assets/images/deleteblack.png',height:14,width: 14 ),
                                                  UiHelper.horizontalSpace(width: 14),
                                                  mediumText14(context, "Delete Devotion", textColor: AppColors.blackColor,),
                                                ],
                                              ).pOnly(bottom: 11),),
                                          ];
                                        },
                                      ),
                                    ),
                                    // mediumText14(context, data.verifiedByAdmin.toString(),textColor:data.verifiedByAdmin.toString()=="Pending"? Colors.orange:const Color(0xff00EFA7),fontWeight: FontWeight.w500,),
                                    mediumText14(context, data.verifiedByAdmin.toString(),textColor:getColorAccToStatus(data),fontWeight: FontWeight.bold),
                                  ],
                                ),
                              ],
                            ).pOnly(left: 16,right: 16),
                            UiHelper.verticalSpace(height: 14),
                            // Image.asset(postListData[index]['image']),
                            // Center(
                            //   child: CachedNetworkImage(
                            //     imageUrl: data.bannerUrl.toString(), // Replace with your
                            //     placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                            //     // errorWidget: (context, url, error) => Icon(Icons.error),///assets/images/post1.png
                            //     errorWidget: (context, url, error) => Image.asset("assets/images/post1.png"),///assets/images/post1.png
                            //     // cacheKey: 'my_unique_cache_key', // Optional
                            //     fadeInDuration: const Duration(seconds: 1),
                            //     fadeInCurve: Curves.easeIn,
                            //     // height: 200,
                            //     // width: 200,
                            //     fit: BoxFit.cover,
                            //   ),
                            // ),
                            // UiHelper.verticalSpace(height: 14),
                            Column( crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                largeText16(context, data.title.toString(),fontWeight: FontWeight.w700,fontSize: 16),///postListData[index]['title']
                                UiHelper.verticalSpace(height: 8),
                              //  smallText12(context, data.description.toString(),fontSize:12,fontWeight: FontWeight.w400),///postListData[index]['content']
                              //   ExpandableText(text: data.description.toString()),///postListData[index]['content']
                                mediumText14(context, data.description.toString()),
                                UiHelper.verticalSpace(height: 8),
                                Row(
                                  children: [
                                    Expanded(child: mediumText14(context, 'Author: ${data.author}',fontWeight: FontWeight.w700)),
                                    // Expanded(child: smallText12(context, 'Credits: "Christianity',fontWeight: FontWeight.w700)),
                                  ],
                                ),
                                UiHelper.verticalSpace(height: 8),
                                // UiHelper.verticalSpace(height: 8),
                                // Row(
                                //   children: [
                                //     Expanded(child: smallText12(context, 'Dig Deeper in Scriptures: ${data.sculpture.toString()}',fontWeight: FontWeight.w700)),
                                //     // Expanded(child: smallText12(context, 'Credits: "Christianity',fontWeight: FontWeight.w700)),
                                //   ],
                                // ),
                                (data.sculpture!=null && data.sculpture!.isNotEmpty
                                && data.verifiedByAdmin.toString() == "Approved")?Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // mediumText14(context, 'Dig Deeper in Scriptures: ', fontWeight: FontWeight.w700),
                                    mediumText14(context, 'Read the Scripture: ', fontWeight: FontWeight.w700),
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
                                      child: HtmlWidget(
                                          data.sculpture.toString(),
                                          // "<div style = 'color:skyBlue'>$sculpture</div>",
                                          textStyle:const TextStyle(color: AppColors.linkColor,fontSize: 14,fontWeight: FontWeight.w700,
                                              decoration: TextDecoration.underline,decorationColor: AppColors.linkUnderlineColor ),
                                          onTapUrl: (url) {
                                            Uri uri = Uri.parse(addHttpIfNeeded(url ??''));
                                            String scheme = uri
                                                .scheme; // Extract the scheme
                                            String host = uri.host;
                                            String path = uri.path;
                                            final Uri toLaunch = Uri(
                                                scheme: scheme,
                                                host: host,
                                                path: path);
                                            // _launched = _launchInAppWithBrowserOptions(toLaunch);

                                            _launchInAppWithBrowserOptions(toLaunch);
                                            return true;
                                          }
                                      ),
                                    ),
                                  ],
                                ):Container(),
                                UiHelper.verticalSpace(height: 4),
                                (data.url!=null && data.url!.isNotEmpty)?Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    mediumText14(context, 'Author Website: ',fontWeight: FontWeight.w700),
                                    Expanded(
                                      child: MyInkWell(
                                        onTap: () async => setState(() {
                                          // Uri uri = Uri.parse(data.url.toString());///postListData[index]['link']
                                          // String scheme = uri.scheme;  // Extract the scheme
                                          // String host = uri.host;
                                          // String path = uri.path;
                                          // final Uri toLaunch = Uri(scheme: scheme, host: host, path: path);
                                          // //       _launched = _launchInAppWithBrowserOptions(toLaunch);
                                          //
                                          // _launchInAppWithBrowserOptions(toLaunch);

                                          Uri uri = Uri.parse(addHttpIfNeeded(data.url ?? ''));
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
                                        }),///postListData[index]['link']
                                        child: Text(data.url.toString(),
                                          style: GoogleFonts.roboto(fontWeight: FontWeight.w700, fontSize: 14,color:AppColors.linkColor,
                                          decoration: TextDecoration.underline
                                              ,decorationColor: AppColors.linkUnderlineColor),
                                        ),
                                      ),
                                    ),
                                  ],
                                ):Container(),
                              ],
                            ).pOnly(left: 16,right: 16),
                            UiHelper.verticalSpace(height: 11),


                          ],
                        );
                      },
                    ),
                    UiHelper.verticalSpace(height: 24),
                  ],
                ),
              ),
            ):Center(
                child: mediumText14(context, Strings.noDataFound));


          return Container();

        },
      ),
    );
  }

  void getSubmittedDevotionData() {
    AppConstants.isInternetConnected().then((value) async{
      if (value) {

        await   BlocProvider.of<LiveLikeIronMenCubit>(context)
            .getSubmittedDevotion();

      } else {
        showToast(message: Strings.noInternetConnection);
      }
    });
  }

  void getSubmittedDevotionData1() {
    AppConstants.isInternetConnected().then((value) async{
      if (value) {

        await   BlocProvider.of<LiveLikeIronMenCubit>(context)
            .getSubmittedDevotion1();

      } else {
        showToast(message: Strings.noInternetConnection);
      }
    });
  }

  String _getTime(SubmittedDevotionData data) {
    String time = "";
    if (data.createdAt != null) {
      // Get current time
      DateTime now = DateTime.now();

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

  getColorAccToStatus(SubmittedDevotionData data) {
    // data.verifiedByAdmin.toString()=="Pending"? Colors.orange:const Color(0xff00EFA7),fontWeight: FontWeight.w500,
    Color color = Colors.orange;

    if(data.verifiedByAdmin.toString() == "Pending"){
      color = Colors.orange;
    }else if(data.verifiedByAdmin.toString() == "Rejected"){
      color = Colors.red;
    }else{
      color = Colors.green;
    }

    return color;
  }


  Future<void> _onRefresh() async{
    getSubmittedDevotionData();
  }
}
