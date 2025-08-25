import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_overlay_loader/flutter_overlay_loader.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/add_prayer_request_response.dart';
import 'package:live_like_iron_man_flutter/model/edit_prayer_request_response.dart';
import 'package:live_like_iron_man_flutter/model/get_all_my_prayer_request_response.dart';
import 'package:live_like_iron_man_flutter/model/get_profile_response.dart';
import 'package:live_like_iron_man_flutter/screens/welcome/welcome.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_appbar.dart';
import 'package:live_like_iron_man_flutter/utils/custom_appbar1.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/shared_preference.dart';
import 'package:live_like_iron_man_flutter/utils/strings.dart';
import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:velocity_x/velocity_x.dart';
import '../../utils/constants.dart';

class AddOrEditPrayer extends StatefulWidget {
  final String? screenType;
  final MyPrayerRequestData? myPrayerRequestData;
  const AddOrEditPrayer({super.key, this.screenType="",this.myPrayerRequestData});

  @override
  State<AddOrEditPrayer> createState() => _AddOrEditPrayerState();
}

class _AddOrEditPrayerState extends State<AddOrEditPrayer> {
  final titleController = TextEditingController();
  final contentController = TextEditingController();

  String? token;
  GetProfileResponse getProfileResponse =  GetProfileResponse();

  bool _isAnonymousCheckboxValue = false;
  String firstName = "";
  String lastName = "";
  String profileImageUrl ="";

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // token = PreferenceManager.getStringValue(key: "token");
    // BlocProvider.of<LiveLikeIronMenCubit>(context).getProfile();
    setInitialData();
    getStoredValue();
    super.initState();
  }

  String? _validateTitle(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a title';
    }
    return null;
  }

  String? _validateDescription(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a description';
    }
    return null;
  }

  Future<void> getStoredValue() async {
    firstName = PreferenceManager.getStringValue(key: "firstName") ?? '';
    lastName = PreferenceManager.getStringValue(key: "lastname") ?? '';
    profileImageUrl = PreferenceManager.getStringValue(key: 'profileImageUrl') ?? "";
  }

  @override
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar:  CustomAppBar1(title: widget.screenType == AppConstants.editPrayerRequestScreen?'Edit Prayer Request':'Prayer Request'),
      body: BlocConsumer<LiveLikeIronMenCubit,LiveLikeIronMenState>(
        listener: (context,state){
          print("sate.status:${state.status}");
          if(state.status == LiveLikeIronMenStatus.addPrayerRequestSuccess){
            AddPrayerRequestResponse addPrayerRequestResponse = state.responseData?.response as AddPrayerRequestResponse;
            // showToast(message: addPrayerRequestResponse.message.toString());
            if(widget.screenType!=AppConstants.isFromPrayerRequestScreen){
              // Navigator.of(context).pop();
              isInternetConnected().then((value) {
                if (value = true) {
                  BlocProvider.of<LiveLikeIronMenCubit>(context).getAllPrayerRequest();
                } else {
                  showToast(message: notConnected);
                }
              });
            }
          }
          if(state.status == LiveLikeIronMenStatus.addPrayerRequestError){
            Loader.hide();
            print("loginsuccess");
            String message = state.errorData?.message ?? state.error ?? "";
            showToast(context: context, message: message);
            if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
              AppConstants.moveToLoginScreen(context);
            }
          }

          if(state.status == LiveLikeIronMenStatus.editMyPrayerSuccess){
            EditPrayerRequestResponse editPrayerRequestResponse = state.responseData?.response as EditPrayerRequestResponse;
            // showToast(message: editPrayerRequestResponse.message.toString());
            Navigator.of(context).pop();
          }

          if(state.status == LiveLikeIronMenStatus.editMyPrayerError){
            Loader.hide();
            print("loginsuccess");
            String message = state.errorData?.message ?? state.error ?? "";
            showToast(context: context, message: message);
            if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
              AppConstants.moveToLoginScreen(context);
            }
          }

        },
        builder: (context,state){
          if (state.status == LiveLikeIronMenStatus.getProfileLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF0DA9AF)),
            );
          }
          return SingleChildScrollView(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ///issue from here
                    Row(
                      children: [
                      /*  ClipRRect(
                            borderRadius: BorderRadius.circular(40),
                            child: customImageAsset(imagePath: 'assets/images/user.png',height: 90,width: 90)),*/
                        ClipOval(
                            child: cachedImageWidget(image:_isAnonymousCheckboxValue?"":profileImageUrl,height: 70,width: 70)),
                        UiHelper.horizontalSpace(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            largeText16(context,
                                _isAnonymousCheckboxValue?Strings.anonymous: "$firstName $lastName",fontSize: 18,fontWeight: FontWeight.w700),
                            UiHelper.verticalSpace(height: 4),
                            // _isAnonymousCheckboxValue?Container():mediumText14(context, '@$lastName',),
                          ],
                        ),
                        const Spacer(),

                      ],
                    ).pOnly(left: 20,right: 20),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        // color: Colors.grey,
                        alignment: Alignment.centerRight,
                        width: 200,
                        // height: 80,
                        child: CheckboxListTile(
                            contentPadding: EdgeInsets.zero,
                            side: const BorderSide(color: Colors.deepOrange),
                            activeColor: AppColors.whiteColor,
                            checkColor: AppColors.blackColor,
                            controlAffinity: ListTileControlAffinity.leading, // This sets the checkbox to the leading position,
                            title:  mediumText14(context,Strings.shareAnonymous,
                            ),
                            value: _isAnonymousCheckboxValue, onChanged: (newValue){
                          setState(() {
                            if(newValue!=null){
                              _isAnonymousCheckboxValue = newValue;
                            }
                          });
                        }),
                      ),
                    ),
                    ///till here
                    BlocConsumer<LiveLikeIronMenCubit,LiveLikeIronMenState>(
                      listener: (context,state){
                        if(state.status == LiveLikeIronMenStatus.addPrayerRequestLoading){
                        }
                        if(state.status == LiveLikeIronMenStatus.addPrayerRequestSuccess){
                          AddPrayerRequestResponse addPrayerRequest = state.responseData?.response as AddPrayerRequestResponse;
                          showToast(message: addPrayerRequest.message.toString());
                          Navigator.pop(context);
                        }
                        if(state.status == LiveLikeIronMenStatus.addPrayerRequestError){
                          print(state.errorData?.message);
                          String message = state.errorData?.message ?? state.error ?? "";
                          showToast(context: context, message: message);
                          Navigator.of(context).pop();
                        }
                      },
                      builder: (context,state){
                        return Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              TextFormField(
                                controller: titleController,
                                textCapitalization: TextCapitalization.sentences,
                                cursorColor: Colors.white,
                                style: GoogleFonts.roboto(
                                    fontWeight: FontWeight.w500, fontSize: 16,
                                    color: Colors.white),
                                validator: _validateTitle,
                                decoration: InputDecoration(
                                    hintText: 'Add Title...',
                                    hintStyle:  GoogleFonts.roboto(
                                        fontWeight: FontWeight.w500, fontSize: 16,
                                        color: Colors.white),
                                    border: InputBorder.none,
                                    counterText: ""
                                ),
                                textInputAction: TextInputAction.next,
                              ).pOnly(left: 20,right: 20,top:12,bottom: 10),
                              const Divider(color: Color(0xff9D9D9D),thickness: 0.3, height: 0, indent: 0,),
                              TextFormField(
                                controller: contentController,
                                textCapitalization: TextCapitalization.sentences,
                                keyboardType: TextInputType.multiline,
                                maxLines: null, // Set to null to allow unlimited lines
                                cursorColor: Colors.white,
                                validator: _validateDescription,
                                style: GoogleFonts.roboto(
                                    fontWeight: FontWeight.w500, fontSize: 16,
                                    color: Colors.white),
                                decoration: InputDecoration(
                                    hintText: 'Add your prayer request...',
                                    hintStyle:  GoogleFonts.roboto(
                                        fontWeight: FontWeight.w500, fontSize: 16,
                                        color: Colors.white),
                                    border: InputBorder.none,
                                    counterText: ""
                                ),
                              ).pOnly(left: 20,right: 20,top:12,bottom: 10),
                              const Divider(color: Color(0xff9D9D9D),thickness: 0.3, height: 0, indent: 0,),
                            //  UiHelper.verticalSpace(height: MediaQuery.of(context).size.height * 0.3, ),
                              UiHelper.verticalSpace(height:40, ),
                            ],
                          ),
                        );
                      },
                    ),
                    gradientButton(context: context,
                      labelText: widget.screenType == AppConstants.editPrayerRequestScreen?'Save':'Share Prayer Request',
                      isLoading:(state.status ==  LiveLikeIronMenStatus.addPrayerRequestLoading ||
                          state.status ==  LiveLikeIronMenStatus.editMyPrayerLoading ),
                      onTap:(){
                        print("title");
                        print(titleController.text.toString());
                        Map<String,dynamic> addPrayerDetails;
                        if(widget.screenType == AppConstants.editPrayerRequestScreen){
                          addPrayerDetails =  {
                            "prayer_id": widget.myPrayerRequestData!.id.toString(),
                            "title": titleController.text.toString(),
                            "description": contentController.text.toString(),
                            "is_anonmyous": _isAnonymousCheckboxValue,
                          };
                        }else{
                          addPrayerDetails =  {
                            "title": titleController.text.toString(),
                            "description": contentController.text.toString(),
                            "is_anonmyous": _isAnonymousCheckboxValue,
                          };
                        }

                        isInternetConnected().then((value){
                          if(value){
                            // if(isValid()){

                              if(_formKey.currentState!.validate()){
                                if(widget.screenType==AppConstants.editPrayerRequestScreen){
                                  BlocProvider.of<LiveLikeIronMenCubit>(context).editPrayerRequest(editMyPrayerData: addPrayerDetails).whenComplete((){
                                    BlocProvider.of<LiveLikeIronMenCubit>(context).getAllMyPrayerRequest();
                                  });
                                }else{
                                  BlocProvider.of<LiveLikeIronMenCubit>(context).addPrayerRequest(
                                      addPrayerDetails
                                  ).whenComplete((){
                                    BlocProvider.of<LiveLikeIronMenCubit>(context).getAllMyPrayerRequest();
                                  });
                                }
                              }
                            // }
                          }
                          else{
                            showToast(message: notConnected);
                          }
                        });
                      },
                    ).pOnly(left: 20,right: 20,),
                    UiHelper.verticalSpace(height: MediaQuery.of(context).size.height * 0.1, ),
                  ],
                ),
              ),
            ),
          );
        },
      ),

    );
  }

  void setInitialData() {
    if(widget.screenType == AppConstants.editPrayerRequestScreen && widget.myPrayerRequestData!=null){
      final data = widget.myPrayerRequestData;
      _isAnonymousCheckboxValue = data!.isAnonmyous??false;
      titleController.text = data.title.toString();
      contentController.text = data.description.toString();
    }
  }

  bool isValid() {
    bool isValid = false;
    String title = titleController.text;
    String prayerRequestDescription = contentController.text;
    if(title.isNotEmpty){
      if(prayerRequestDescription.isNotEmpty){
        isValid = true;
      }else{
        showToast(message: Strings.pleaseEnterPrayerRequestDescription);
      }
    }else{
      showToast(message: Strings.pleaseEnterTitle);
    }

    return isValid;
  }
}
