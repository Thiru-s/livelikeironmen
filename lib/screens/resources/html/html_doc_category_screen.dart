import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/get_document_detail_response.dart';
import 'package:live_like_iron_man_flutter/model/get_html_doc_detail_response.dart';
import 'package:live_like_iron_man_flutter/screens/resources/documents/document_details.dart';
import 'package:live_like_iron_man_flutter/screens/resources/html/html_document_details_screen.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_appbar1.dart';
import 'package:flutter/cupertino.dart';
import 'package:live_like_iron_man_flutter/utils/strings.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../utils/custom_widgets.dart';

class HtmlDocumentCategoryScreen extends StatefulWidget {
  final String documentId;
  final String title;

  const HtmlDocumentCategoryScreen(
      {super.key, required this.documentId, required this.title});

  @override
  State<HtmlDocumentCategoryScreen> createState() => _HtmlDocumentCategoryScreenState();
}

class _HtmlDocumentCategoryScreenState extends State<HtmlDocumentCategoryScreen> {
  List<HtmlDocumentDetail> documentList = [];

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF333333),
      appBar: CustomAppBar1(
        title: widget.title.toString(),
        onTap: () {
          Navigator.of(context).pop();
        },
      ),
      // appBar: AppBar(
      //   title: largeText16(context, widget.title.toString()),
      //   automaticallyImplyLeading: true,
      // ),
      body: BlocConsumer<LiveLikeIronMenCubit, LiveLikeIronMenState>(
          listener: (context, state) {
        if (state.status == LiveLikeIronMenStatus.getHtmlDocDetailSuccess) {
          GetHtmlDocDetailResponse getHtmlDocDetailResponse =
              state.responseData?.response as GetHtmlDocDetailResponse;
          documentList.clear();
          if (getHtmlDocDetailResponse.data != null &&
              getHtmlDocDetailResponse.data!.htmlDocumentDetails != null) {
            documentList
                .addAll(getHtmlDocDetailResponse.data!.htmlDocumentDetails!);
          }
          // showToast(
          //     context: context,
          //     message: getDocumentDetailResponse.message.toString());
        }

        if (state.status == LiveLikeIronMenStatus.getHtmlDocDetailError) {
          String message = state.errorData?.message ?? state.error ?? "";
          showToast(context: context, message: message);
          if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
            AppConstants.moveToLoginScreen(context);
          }
        }
      }, builder: (context, state) {
        if (state.status == LiveLikeIronMenStatus.getHtmlDocDetailLoading) {
          return const Center(
              child: CircularProgressIndicator(
            color: AppColors.whiteColor,
          ));
        }

        if (state.status == LiveLikeIronMenStatus.getHtmlDocDetailError) {
          return Center(
            child: largeText16(context, Strings.somethingWentWrong),
          );
        }

        // if (state.status == LiveLikeIronMenStatus.getDocumentDetailSuccess) {
        return RefreshIndicator(
          onRefresh: _refreshPage,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                documentList.isNotEmpty
                    ? ListView.separated(
                        shrinkWrap: true,
                        itemCount: documentList.length,
                        itemBuilder: (context, index) {
                          final data = documentList[index];

                          return Column(
                            children: [
                              index == 0
                                  ? const Column(
                                      children: [
                                        SizedBox(
                                          height: 6,
                                        ),
                                        Divider(
                                          thickness: 0.5,
                                          color: Color(0xFF9D9D9D),
                                        ),
                                      ],
                                    )
                                  : Container(),
                              GestureDetector(
                                onTap: () {
                                  // pushScreen(
                                  //   context, withNavBar: false,
                                  // Navigator.push(context, MaterialPageRoute(
                                  //     builder: (BuildContext context) {
                                  //   return HtmlDocumentDetailsScreen(
                                  //     title: widget.title.toString(),
                                  //     documentDetail: data,
                                  //   );
                                  // }));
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
                                },
                                child: ListTile(
                                  leading: Padding(
                                    padding: const EdgeInsets.all(5.0),
                                    // child: Image.asset(
                                    //   "assets/images/holybible.png",
                                    //   height: 60,
                                    //   width: 45,
                                    // ),
                                    child: CachedNetworkImage(
                                      imageUrl: data.thumbnailUrl.toString(),
                                      imageBuilder: (context, imageProvider) =>
                                          Container(
                                            height: 150,
                                            width: 100,
                                        decoration: BoxDecoration(
                                          // shape: BoxShape.circle,
                                          // borderRadius: BorderRadius.circular(borderRadiusValue),
                                          borderRadius: const BorderRadius.only(
                                            topLeft: Radius.circular(2),
                                            topRight: Radius.circular(2),
                                          ),
                                          image: DecorationImage(
                                              image: imageProvider,
                                              fit: BoxFit.cover),
                                        ),
                                      ),
                                      placeholder: (context, url) =>
                                          const SizedBox(
                                              width: 20,
                                              height: 20,
                                              child: CircularProgressIndicator()),
                                      errorWidget: (context, url, error) =>
                                          const SizedBox(
                                        height: 60,
                                        width: 45,
                                      ),
                                    ),
                                  ),
                                  title: largeText16(
                                      context, data.subCategoryTitle.toString()),
                                  trailing: Image.asset(
                                      "assets/images/forward.png",
                                      height: 18,
                                      width: 18),
                                ),
                              ),
                              index == documentList.length - 1
                                  ? const Column(
                                      children: [
                                        SizedBox(
                                          height: 6,
                                        ),
                                        Divider(
                                          thickness: 0.5,
                                          color: Color(0xFF9D9D9D),
                                        ),
                                      ],
                                    )
                                  : Container()
                            ],
                          );
                        },
                        separatorBuilder: (context, index) {
                          // const SizedBox(
                          //   height: 6,
                          // ),

                          return const Divider(
                            thickness: 0.5,
                            color: Color(0xFF9D9D9D),
                          );
                        },
                      )
                    : Center(
                        child: largeText16(
                            context, 'There is no document available',
                            fontSize: 18,textColor:AppColors.whiteColor)),
              ],
            ),
          ),
        );
        // }

        return Container();
      }),
    );
  }

  Future<void> getData() async {
    await BlocProvider.of<LiveLikeIronMenCubit>(context)
        .getHtmlDocDetail(documentId: widget.documentId.toString());
  }

  Future<void> _refreshPage() async {
    await getData();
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
}
