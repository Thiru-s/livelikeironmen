

import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/get_profile_response.dart';
import 'package:live_like_iron_man_flutter/screens/profile/edit_profile.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/constants.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/shared_preference.dart';
import 'package:velocity_x/velocity_x.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {

  String? email;
  String? token;
  String? firstName;
  String? lastName;
  String? phone;
  String? lastname;

  bool initialLoading = true;
  final firstnameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  GetProfileResponse getProfileResponse = GetProfileResponse();

  bool isLoading = false;

  @override
  void initState() {
    // email = PreferenceManager.getStringValue(key: "email");
    token = PreferenceManager.getStringValue(key: "token");

    // firstName = PreferenceManager.getStringValue(key: "name");
    // phone = PreferenceManager.getStringValue(key: "phone");
    // lastname = PreferenceManager.getStringValue(key: "lastname");

    isInternetConnected().then((value){
      if(value == true){
        BlocProvider.of<LiveLikeIronMenCubit>(context).getProfile();
      }
      else{
        showToast(message: notConnected);
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: commonAppBar(context: context, data: "Edit Profile"),
      body: BlocConsumer<LiveLikeIronMenCubit, LiveLikeIronMenState>(
        listener: (context,state){
          if(state.status == LiveLikeIronMenStatus.getProfileSuccess){
            getProfileResponse = state.responseData?.response as GetProfileResponse;
            emailController.text = getProfileResponse.data!.email.toString();
            firstnameController.text = getProfileResponse.data!.firstName.toString();
            lastNameController.text = getProfileResponse.data!.lastName.toString();
            phoneController.text = getProfileResponse.data!.phone.toString();
            initialLoading = false;
            PreferenceManager.insertValue(key: "firstName", value:  getProfileResponse.data?.firstName.toString());
            PreferenceManager.insertValue(key: "phone", value: getProfileResponse.data?.phone.toString());
            PreferenceManager.insertValue(key: "lastname", value: getProfileResponse.data?.lastName.toString());
            // PreferenceManager.insertValue(key: "profileImageUrl", value: "$BASEURL${getProfileResponse.data?.profileUrl??''}");
            PreferenceManager.insertValue(key: "profileImageUrl", value: "${getProfileResponse.data?.profileUrl??''}");
          }
          if(state.status == LiveLikeIronMenStatus.getProfileError){
            setState(() {
              initialLoading = false;
            });
          }
        },
        builder: (context,state){
         if(state.status == LiveLikeIronMenStatus.getProfileLoading || initialLoading){
           return const Center(
             child: CircularProgressIndicator(color: Color(0xFF0DA9AF)),
           );
         }
          return Padding(
            padding: const EdgeInsets.only(left: 16,right: 16),
            child: Column(
              children: [
                // image != null?
                //  Image.file(File(image as String))
                // :Image.asset("assets/images/profile.png",height: 99,width: 99,),
                SizedBox(
                  height: 100,
                  width: 100,
                  child: ClipOval(
                    child: cachedImageWidget(
                        image:"${getProfileResponse.data?.profileUrl??''}"),
                        // image:"$BASEURL/${getProfileResponse.data?.profileUrl??''}"),
                  ),
                ),
                const SizedBox(height: 25,),
                Container(
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  child: TextFormField(
                    controller: firstnameController,
                    enabled: false,
                    style: GoogleFonts.roboto(fontWeight: FontWeight.w400, fontSize: 14, color: AppColors.blackColor,),
                    decoration: InputDecoration(
                      hintText: firstName.toString(),
                      hintStyle: GoogleFonts.roboto(fontWeight: FontWeight.w400, fontSize: 14, color:const Color(0xff969594)),
                      contentPadding: const EdgeInsets.only(top: 15),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Image.asset("assets/images/person.png"),
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20,),
                Container(
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  child: TextFormField(
                    controller: lastNameController,
                    enabled: false,
                    style: GoogleFonts.roboto(fontWeight: FontWeight.w400, fontSize: 14, color: AppColors.blackColor,),
                    decoration: InputDecoration(
                      hintText: lastname.toString(),
                      hintStyle: GoogleFonts.roboto(fontWeight: FontWeight.w400, fontSize: 14, color:const Color(0xff969594)),
                      contentPadding: const EdgeInsets.only(top: 15),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Image.asset("assets/images/person.png"),
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),

                    ),
                  ),
                ),
                const SizedBox(height: 20,),
                Container(
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  child: TextFormField(
                    controller: emailController,
                    enabled: false,
                    style: GoogleFonts.roboto(fontWeight: FontWeight.w400, fontSize: 14, color:AppColors.blackColor),
                    decoration: InputDecoration(
                      hintText: email.toString(),
                      hintStyle: GoogleFonts.roboto(fontWeight: FontWeight.w400, fontSize: 14, color:const Color(0xff969594)),
                      contentPadding: const EdgeInsets.only(top: 14),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(18.0),
                        child: Image.asset("assets/images/email.png"),
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  child: TextFormField(
                    controller: phoneController,
                    enabled: false,
                    style: GoogleFonts.roboto(fontWeight: FontWeight.w400, fontSize: 14, color:AppColors.blackColor),
                    decoration: InputDecoration(
                      hintText: phone.toString(),
                      hintStyle: GoogleFonts.roboto(fontWeight: FontWeight.w400, fontSize: 14, color:const Color(0xff969594)),
                      contentPadding: const EdgeInsets.only(top: 14),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Image.asset("assets/images/phone.png",width: 11,height: 15,),
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                gradientButton(context: context, labelText: 'Edit',
                  width: 135,
                  onTap: ()async{
                   final result = await Navigator.push(context, MaterialPageRoute(
                        builder: (BuildContext context){return const EditProfile();}));

                   if(result!=null){
                     BlocProvider.of<LiveLikeIronMenCubit>(context).getProfile();
                   }
                  },
                ).pOnly(left: 20,right: 20,),
              ],
            ),
          );
        },
      ),
    );
  }
 }
