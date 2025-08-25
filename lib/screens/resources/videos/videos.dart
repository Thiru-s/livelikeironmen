import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/get_document_response.dart';
import 'package:live_like_iron_man_flutter/screens/resources/documents/document_category.dart';
import 'package:live_like_iron_man_flutter/screens/resources/videos/video_category.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_appbar1.dart';
import 'package:live_like_iron_man_flutter/utils/strings.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:flutter/cupertino.dart';
import 'package:velocity_x/velocity_x.dart';
import '../../../utils/custom_widgets.dart';

class Videos extends StatefulWidget {
  final String title;

  const Videos({super.key, required this.title});

  @override
  State<Videos> createState() => _VideosState();
}

class _VideosState extends State<Videos> {
  List<DocumentData> videoList = [];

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
        title: widget.title,
        onTap: () {
          Navigator.of(context).pop();
        },
      ),
      body: BlocConsumer<LiveLikeIronMenCubit, LiveLikeIronMenState>(
          listener: (context, state) {
        if (state.status == LiveLikeIronMenStatus.getVideoSuccess) {
          GetDocumentOrVideoResponse getDocumentResponse =
              state.responseData?.response as GetDocumentOrVideoResponse;
          videoList.clear();
          if (getDocumentResponse.data != null) {
            videoList.addAll(getDocumentResponse.data!);
          }
          // showToast(
          //     context: context,
          //     message: getDocumentResponse.message.toString());
        }

        if (state.status == LiveLikeIronMenStatus.getVideoError) {
          String message = state.errorData?.message ?? state.error ?? "";
          showToast(context: context, message: message);

          if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
            AppConstants.moveToLoginScreen(context);
          }
        }
      }, builder: (context, state) {
        if (state.status == LiveLikeIronMenStatus.getVideoLoading) {
          return const Center(
              child: CircularProgressIndicator(
            color: AppColors.whiteColor,
          ));
        }

        if (state.status == LiveLikeIronMenStatus.getVideoError) {
          return Center(
            child: largeText16(context, Strings.noVideosAvailable),
          );
        }

        if (state.status == LiveLikeIronMenStatus.getVideoSuccess) {
          return RefreshIndicator(
            onRefresh: _refreshPage,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  videoList.isNotEmpty
                      ? ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: videoList.length,
                          itemBuilder: (context, index) {
                            final data = videoList[index];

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
                                    pushScreen(
                                      context, withNavBar: false,
                                      screen: VideoCategory(
                                        videoId: data.id.toString(),
                                        title: data.title.toString(),
                                      ),
                                      //  pageTransitionAnimation: DocumentCategory.cupertino,
                                    ).then((_) {
                                      getData();
                                    });
                                  },
                                  child: ListTile(
                                    // leading: Padding(
                                    //   padding: const EdgeInsets.all(5.0),
                                    //   child: Image.asset("assets/images/video.png",height: 60,width: 45,),
                                    // ),
                                    leading: Padding(
                                      padding: const EdgeInsets.all(5.0),
                                      // child: Image.asset(
                                      //   "assets/images/holybible.png",
                                      //   height: 60,
                                      //   width: 45,
                                      // ),
                                      child: CachedNetworkImage(
                                        imageUrl:
                                            data.categoryThumbnail.toString(),
                                        imageBuilder:
                                            (context, imageProvider) =>
                                                Container(
                                          height: 150,
                                          width: 100,
                                          decoration: BoxDecoration(
                                            // shape: BoxShape.circle,
                                            // borderRadius: BorderRadius.circular(borderRadiusValue),
                                            borderRadius:
                                                const BorderRadius.only(
                                              topLeft: Radius.circular(2),
                                              topRight: Radius.circular(2),
                                            ),
                                            image: DecorationImage(
                                              image: imageProvider,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        placeholder: (context, url) =>
                                            const SizedBox(
                                                width: 20,
                                                height: 20,
                                                child:
                                                    CircularProgressIndicator()),
                                        errorWidget: (context, url, error) =>
                                            const SizedBox(
                                          height: 60,
                                          width: 45,
                                        ),
                                      ),
                                    ),
                                    title: largeText16(
                                        context, data.title.toString()),
                                    trailing: Image.asset(
                                        "assets/images/forward.png",
                                        height: 18,
                                        width: 18),
                                  ),
                                ),
                                index == videoList.length - 1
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
                              fontSize: 18)),
                ],
              ),
            ),
          );
        }

        return Container();
      }),
    );
  }

  Future<void> getData() async {
    await BlocProvider.of<LiveLikeIronMenCubit>(context).getVideos();
  }

  Future<void> _refreshPage() async {
    await getData();
  }
}
