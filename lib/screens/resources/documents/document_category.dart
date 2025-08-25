import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/get_document_detail_response.dart';
import 'package:live_like_iron_man_flutter/screens/resources/documents/document_details.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_appbar1.dart';
import 'package:flutter/cupertino.dart';
import '../../../utils/custom_widgets.dart';

class DocumentCategory extends StatefulWidget {
  final String documentId;
  final String title;

  const DocumentCategory(
      {super.key, required this.documentId, required this.title});

  @override
  State<DocumentCategory> createState() => _DocumentCategoryState();
}

class _DocumentCategoryState extends State<DocumentCategory> {
  List<DocumentDetail> documentList = [];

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
        if (state.status == LiveLikeIronMenStatus.getDocumentDetailSuccess) {
          GetDocumentDetailResponse getDocumentDetailResponse =
              state.responseData?.response as GetDocumentDetailResponse;
          documentList.clear();
          if (getDocumentDetailResponse.data != null &&
              getDocumentDetailResponse.data!.documentDetails != null) {
            documentList
                .addAll(getDocumentDetailResponse.data!.documentDetails!);
          }
          // showToast(
          //     context: context,
          //     message: getDocumentDetailResponse.message.toString());
        }

        if (state.status == LiveLikeIronMenStatus.getDocumentDetailError) {
          String message = state.errorData?.message ?? state.error ?? "";
          showToast(context: context, message: message);
          if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
            AppConstants.moveToLoginScreen(context);
          }
        }
      }, builder: (context, state) {
        if (state.status == LiveLikeIronMenStatus.getDocumentDetailLoading) {
          return const Center(
              child: CircularProgressIndicator(
            color: AppColors.whiteColor,
          ));
        }

        if (state.status == LiveLikeIronMenStatus.getDocumentDetailError) {
          return Container();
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
                                  Navigator.push(context, MaterialPageRoute(
                                      builder: (BuildContext context) {
                                    return DocumentDetails(
                                      title: widget.title.toString(),
                                      documentDetail: data,
                                    );
                                  }));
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
                                              fit: BoxFit.fill),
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
                                      context, data.subTitle.toString()),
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
        .getDocumentDetail(documentId: widget.documentId.toString());
  }

  Future<void> _refreshPage() async {
    await getData();
  }
}
