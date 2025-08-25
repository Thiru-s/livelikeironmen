
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/get_content_response.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/strings.dart';
import '../../utils/color.dart';
import '../../utils/custom_widgets.dart';
import 'package:html/parser.dart';

class AboutUs extends StatefulWidget {
  final String screenFrom;
  const AboutUs({Key? key, required this.screenFrom}) : super(key: key);

  @override
  State<AboutUs> createState() => _AboutUsState();
}

class _AboutUsState extends State<AboutUs> {

  String content = "";

  @override
  void initState() {
    if(widget.screenFrom == AppConstants.termsAndCondition){
      getData(contentType: "1" );
    }else if(widget.screenFrom == AppConstants.privacyPolicy){
      getData(contentType: "2" );
    }else if(widget.screenFrom == AppConstants.aboutUs){
      getData(contentType: "3");
    }else{
      getData(contentType: "1");
    }
    super.initState();
  }

  String _removeHtmlTags(String htmlString) {
    final document = parse(htmlString);
    return document.body?.text ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: AppColors.bgColor,
      appBar: commonAppBar(context: context, data: widget.screenFrom),
      body: BlocConsumer<LiveLikeIronMenCubit,LiveLikeIronMenState>(listener: (context,state){
        if (state.status ==
            LiveLikeIronMenStatus.getContentSuccess) {
          GetContentResponse getContentResponse = state
              .responseData?.response as GetContentResponse;
          if(getContentResponse.data!=null) {
            setState(() {
              // content = _removeHtmlTags(getContentResponse.data!.content.toString());
              content = getContentResponse.data!.content.toString();
            });
          }
          // showToast(message: getContentResponse.message.toString());
        }

        if (state.status == LiveLikeIronMenStatus.getContentError) {
          String message = state.errorData?.message ?? state.error ?? "";
          showToast(context: context, message: message);
          if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
            AppConstants.moveToLoginScreen(context);
          }
        }
      }, builder: (BuildContext context, state) {

        if(state.status == LiveLikeIronMenStatus.getContentLoading){
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF0DA9AF)),
          );
        }

        if(state.status == LiveLikeIronMenStatus.getContentError){
          return  Center(
            child: largeText16(context, Strings.somethingWentWrong),
          );
        }
        return RefreshIndicator(
          onRefresh: _refreshPage,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(left: 18,right: 18,),
              child: Column(
                children: [
                  //this is urvi//
                  // commonText(data: content, fontSize: 16, fontWeight: FontWeight.w400, fontFamily: "Roboto", color: Colors.white,),
                  // Html(data: content)
                  HtmlWidget(content,)
                ],
              ),
            ),
          ),
        );
      },),
    );
  }

  Future<void> getData({required String contentType}) async {
    AppConstants.isInternetConnected().then((value) {
      if (value) {
        BlocProvider.of<LiveLikeIronMenCubit>(context).getTermsAndCondition(contentType: contentType);
      } else {
        showToast(message: Strings.noInternetConnection);
      }
    });
  }

  Future<void> _refreshPage() async{
    if(widget.screenFrom == AppConstants.termsAndCondition){
      await getData(contentType: "1" );
    }else if(widget.screenFrom == AppConstants.privacyPolicy){
      await getData(contentType: "2" );
    }else if(widget.screenFrom == AppConstants.aboutUs){
      await getData(contentType: "3" );
    }else{
      await getData(contentType: "1" );
    }
  }
}
