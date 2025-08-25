// import 'dart:async';
// import 'dart:io';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:intl_phone_field/intl_phone_field.dart';
// import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
// import 'package:live_like_iron_man_flutter/model/get_profile_response.dart';
// import 'package:live_like_iron_man_flutter/model/update_profile_response.dart';
// import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
// import 'package:live_like_iron_man_flutter/utils/color.dart';
// import 'package:live_like_iron_man_flutter/utils/constants.dart';
// import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
// import 'package:live_like_iron_man_flutter/utils/shared_preference.dart';
// import 'package:velocity_x/velocity_x.dart';
//
// class EditProfile extends StatefulWidget {
//   const EditProfile({super.key});
//
//   @override
//   State<EditProfile> createState() => _EditProfileState();
// }
//
// class _EditProfileState extends State<EditProfile> {
//
//   GetProfileResponse getProfileResponse = GetProfileResponse();
//   bool initialLoading = true;
//   File? selectedImage;
//   final picker = ImagePicker();
//   File? filePath = null;
//
//   String countryCode = "";
//   String countryISOCode = "US";
//
//   Future getImageFromGallery() async {
//     final pickFile = await picker.pickImage(source: ImageSource.gallery);
//     setState(() {
//       if(pickFile == null){
//         Navigator.of(context).pop();
//       }
//       if (pickFile != null) {
//         Navigator.of(context).pop();
//
//         filePath = File(pickFile.path);
//         selectedImage = File(pickFile.path);
//       }
//     });
//   }
//
//   Future getImageFromCamera() async {
//     final pickFile = await picker.pickImage(source: ImageSource.camera);
//     setState(() {
//       if(pickFile == null){
//         Navigator.of(context).pop();
//       }
//       if (pickFile != null) {
//         Navigator.of(context).pop();
//         filePath = File(pickFile.path);
//         selectedImage = File(pickFile.path);
//       }
//     });
//   }
//
//   String imageUrl = "";
//
//   dynamic pickImageError;
// /*
//   @override
//   void initState() {
//     name = PreferenceManager.getStringValue(key: "name");
//     lastName = PreferenceManager.getStringValue(key: "lastName");
//     email = PreferenceManager.getStringValue(key: "email");
//     phone = PreferenceManager.getStringValue(key: "phone");
//     token = PreferenceManager.getStringValue(key: "token");
//     lastName = PreferenceManager.getStringValue(key: "lastname");
//     super.initState();
//   }*/
//
//
//   @override
//   void initState() {
//     getData();
//
//     super.initState();
//   }
//
//   final firstNameController = TextEditingController();
//   final lastNameController = TextEditingController();
//   final emailController = TextEditingController();
//   final phoneController = TextEditingController();
//
//   final _formKey = GlobalKey<FormState>();
//
//   String? _validateFirstName(String? value) {
//     RegExp regex = RegExp(r'^[a-zA-Z ]+$');
//     if(firstNameController.text.isEmpty){
//       return "Please Enter First Name";
//     }
//     if (!regex
//         .hasMatch(firstNameController.text)) {
//       return VALID_NAME_VALIDATION;
//     }
//     return null;
//   }
//
//   String? _validateLastName(String? value) {
//     RegExp regex = RegExp(r'^[a-zA-Z ]+$');
//     if(lastNameController.text.isEmpty){
//       return EMPTY_LASTNAME_VALIDATION;
//     }
//     if (!regex
//         .hasMatch(lastNameController.text)) {
//       return "Please Enter Correct Last Name";
//     }
//     return null;
//   }
//
//   FutureOr<String?> _validateMobileNumber(value) {
//     if (value == null || value.isEmpty) {
//       return 'Please enter your phone number';
//     }
//     final phoneRegExp = RegExp(r'^\+?1?\d{9,15}$');
//     if (!phoneRegExp.hasMatch(value)) {
//       return 'Please enter a valid phone number';
//     }
//     return null;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.bgColor,
//       appBar: commonAppBar(context: context, data: "Edit Profile"),
//       body: BlocConsumer<LiveLikeIronMenCubit, LiveLikeIronMenState>(
//         listener: (context,state){
//           print('state.status:$state.status');
//           if(state.status == LiveLikeIronMenStatus.getProfileSuccess1){
//             getProfileResponse = state.responseData?.response as GetProfileResponse;
//             initialLoading = false;
//             emailController.text = getProfileResponse.data!.email.toString();
//             firstNameController.text = getProfileResponse.data!.firstName.toString();
//             lastNameController.text = getProfileResponse.data!.lastName.toString();
//             phoneController.text = getProfileResponse.data!.phone.toString();
//             countryCode = getProfileResponse.data!.countryCode.toString();
//             countryISOCode = getProfileResponse.data!.countryDescription.toString();
//             PreferenceManager.insertValue(key: "email", value: emailController.text.toString());
//             PreferenceManager.insertValue(key: "firstName", value:  getProfileResponse.data?.firstName.toString());
//             PreferenceManager.insertValue(key: "phone", value: getProfileResponse.data?.phone.toString());
//             PreferenceManager.insertValue(key: "lastname", value: getProfileResponse.data?.lastName.toString());
//             // PreferenceManager.insertValue(key: "profileImageUrl", value: "$BASEURL${getProfileResponse.data?.profileUrl??''}");
//             PreferenceManager.insertValue(key: "profileImageUrl", value: "${getProfileResponse.data?.profileUrl??''}");
//
//           }
//           // if(state.status == LiveLikeIronMenStatus.getProfileError1){
//           //   String message = state.errorData?.message ?? state.error ?? "";
//           //   showToast(context: context, message: message);
//           //   if(message == AppConstants.yourAccountIsInactivated){
//           //     AppConstants.moveToLoginScreen(context);
//           //   }
//           // }
//           if(state.status == LiveLikeIronMenStatus.getProfileError1){
//             initialLoading = false;
//             String message = state.errorData?.message ?? state.error ?? "";
//             showToast(context: context, message: message);
//             if(message == AppConstants.yourAccountIsInactivated){
//               AppConstants.moveToLoginScreen(context);
//             }
//           }
//           if (state.status == LiveLikeIronMenStatus.updateProfileSuccess) {
//             UpdateProfileResponse updateProfileResponse = state.responseData?.response;
//             imageUrl = updateProfileResponse.data?.profileUrl.toString() ?? "";
//             showToast(message: updateProfileResponse.message.toString(),);
//             PreferenceManager.insertValue(key: "firstName", value:  updateProfileResponse.data?.firstName.toString());
//             PreferenceManager.insertValue(key: "phone", value: updateProfileResponse.data?.phone.toString());
//             PreferenceManager.insertValue(key: "lastname", value: updateProfileResponse.data?.lastName.toString());
//             // PreferenceManager.insertValue(key: "profileImageUrl", value: "$BASEURL/${updateProfileResponse.data?.profileUrl??''}");
//             PreferenceManager.insertValue(key: "profileImageUrl", value: updateProfileResponse.data?.profileUrl??'');
//             Navigator.pop(context, 'modified');
//           }
//           if (state.status == LiveLikeIronMenStatus.updateProfileError) {
//             String message = state.errorData?.message ?? state.error ?? "";
//             showToast(context: context, message: message);
//             if(message == AppConstants.yourAccountIsInactivated){
//               AppConstants.moveToLoginScreen(context);
//             }
//           }
//         },
//         builder: (context,state){
//           if(state.status == LiveLikeIronMenStatus.getProfileLoading1 ||  initialLoading){
//             return const Center(
//               child: CircularProgressIndicator(color: Color(0xFF0DA9AF)),
//             );
//           }
//           return RefreshIndicator(
//             onRefresh: _onRefresh,
//             child: SingleChildScrollView(
//               physics: const AlwaysScrollableScrollPhysics(),
//               child: Padding(
//                 padding: const EdgeInsets.only(left: 20, right: 20,),
//                 child: Form(
//                   key: _formKey,
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Stack(
//                         alignment: Alignment.bottomRight,
//                         children: <Widget>[
//                           GestureDetector(
//                               onTap: () {
//                                 // FocusScope.of(context).requestFocus(FocusNode());
//                                 // showModalBottomSheet(
//                                 //     context: context,
//                                 //     builder: (BuildContext context) {
//                                 //       return StatefulBuilder(
//                                 //           builder: (context, stateSetter) {
//                                 //             return Container(
//                                 //               height: MediaQuery.of(context).size.height/9.5,
//                                 //               width: double.infinity,
//                                 //               decoration: const BoxDecoration(
//                                 //                 color: Colors.white,
//                                 //                 borderRadius: BorderRadius.only(
//                                 //                   topLeft: Radius.circular(12),
//                                 //                   topRight: Radius.circular(12),
//                                 //                 ),
//                                 //               ),
//                                 //               child: Column(
//                                 //                 children: [
//                                 //                   GestureDetector(
//                                 //                     onTap:(){
//                                 //                       getImageFromGallery();
//                                 //                     },
//                                 //                     child: Padding(
//                                 //                       padding: const EdgeInsets.only(left: 8,right: 8,top: 8),
//                                 //                       child: commonText(
//                                 //                         data: "Image From Gallery",
//                                 //                         fontSize: 14,
//                                 //                         fontWeight: FontWeight.w500,
//                                 //                         fontFamily: "Roboto",
//                                 //                         color: Color(0xFF969594),
//                                 //                       ),
//                                 //                     ),
//                                 //                   ),
//                                 //                   const Divider(
//                                 //                     color: Colors.black,
//                                 //                     thickness: 1,
//                                 //                   ),
//                                 //                   GestureDetector(
//                                 //                     onTap:(){
//                                 //                       getImageFromCamera();
//                                 //                     },
//                                 //                     child: Padding(
//                                 //                       padding: const EdgeInsets.only(left: 8,right: 8,bottom: 8),
//                                 //                       child: commonText(
//                                 //                         data: "Image From Camera",
//                                 //                         fontSize: 14,
//                                 //                         fontWeight: FontWeight.w500,
//                                 //                         fontFamily: "Roboto",
//                                 //                         color: Color(0xFF969594),
//                                 //                       ),
//                                 //                     ),
//                                 //                   ),
//                                 //                 ],
//                                 //               ),
//                                 //             );
//                                 //           });
//                                 //     });
//                                 // Navigator.pop(context);
//                               },
//                               child:
//                               SizedBox(
//                                 height: 100,
//                                 width: 100,
//                                 child: ClipOval(
//                                   child: selectedImage != null?Image.file(selectedImage!, fit: BoxFit.cover,
//                                   ):cachedImageWidget(image:"${getProfileResponse.data?.profileUrl??''}",height: 70,width: 70),
//                                 ),
//                               )
//                           ),
//                           Positioned(
//                             bottom: 7,
//                             right: 0,
//                             child: InkWell(
//                               onTap: (){
//                                 FocusScope.of(context).requestFocus(FocusNode());
//                                 showModalBottomSheet(
//                                     context: context,
//                                     builder: (BuildContext context) {
//                                       return StatefulBuilder(
//                                           builder: (context, stateSetter) {
//                                             return Container(
//                                               height: MediaQuery.of(context).size.height/9.5,
//                                               width: double.infinity,
//                                               decoration: const BoxDecoration(
//                                                 color: Colors.white,
//                                                 borderRadius: BorderRadius.only(
//                                                   topLeft: Radius.circular(14),
//                                                   topRight: Radius.circular(14),
//                                                 ),
//                                               ),
//                                               child: Column(
//                                                 children: [
//                                                   GestureDetector(
//                                                     onTap:(){
//                                                       getImageFromGallery();
//                                                     },
//                                                     child: Padding(
//                                                       padding: const EdgeInsets.only(left: 8,right: 8,top: 8),
//                                                       child: commonText(
//                                                         data: "Image From Gallery",
//                                                         fontSize: 14,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontFamily: "Roboto",
//                                                         color: const Color(0xFF969594),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                   const Divider(
//                                                     color: Colors.black,
//                                                     thickness: 1,
//                                                   ),
//                                                   GestureDetector(
//                                                     onTap:(){
//                                                       getImageFromCamera();
//                                                     },
//                                                     child: Padding(
//                                                       padding: const EdgeInsets.only(left: 8,right: 8,bottom: 8),
//                                                       child: commonText(
//                                                         data: "Image From Camera",
//                                                         fontSize: 14,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontFamily: "Roboto",
//                                                         color: const Color(0xFF969594),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ],
//                                               ),
//                                             );
//                                           });
//                                     });
//                               },
//                               // child: Image.asset(
//                               //   "assets/images/editpad.png",
//                               //   height: 26,
//                               //   width: 26,
//                               // ),
//                               child: Container(
//                                   width: 34,
//                                   height: 34,
//                                   decoration: const BoxDecoration(
//                                       shape: BoxShape.circle,
//                                       color: AppColors.blackColor
//                                   ),
//                                   child: const Icon(Icons.camera_alt,color: Color(0xFF969594),)),
//                             ),
//                           )
//                         ],
//                       ),
//                       const SizedBox(
//                         height: 25,
//                       ),
//                       Column(
//                         children: [
//                           TextFormField(
//                             controller: firstNameController,
//                             enabled: true,
//                             style: GoogleFonts.roboto(
//                               fontWeight: FontWeight.w400,
//                               fontSize: 14,
//                               color: AppColors.whiteColor,
//                             ),
//                             textCapitalization:TextCapitalization.words,
//                             validator: _validateFirstName,
//                             decoration: InputDecoration(
//                               hintText: "Please Enter First Name",
//                               hintStyle: GoogleFonts.roboto(
//                                   fontWeight: FontWeight.w400,
//                                   fontSize: 14,
//                                   color:  Colors.white),
//                               contentPadding: const EdgeInsets.only(top: 15),
//                               prefixIcon: Padding(
//                                 padding: const EdgeInsets.all(16.0),
//                                 child: Image.asset(
//                                   "assets/images/person.png",
//                                   height: 16,width: 16,
//                                   color: AppColors.whiteColor,
//                                 ),
//                               ),
//                               suffixIcon: Padding(
//                                 padding: const EdgeInsets.all(19.0),
//                                 child: Image.asset(
//                                   "assets/images/pencil.png",
//                                   height: 16,width: 16,
//                                   color: AppColors.whiteColor,
//                                 ),
//                               ),
//                               enabledBorder: const UnderlineInputBorder(
//                                 borderSide: BorderSide(color: AppColors.whiteColor),
//                               ),
//                               focusedBorder: const UnderlineInputBorder(
//                                 borderSide: BorderSide(color: AppColors.whiteColor),
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 20),
//                           TextFormField(
//                             controller: lastNameController,
//                             enabled: true,
//                             style: GoogleFonts.roboto(
//                               fontWeight: FontWeight.w400,
//                               fontSize: 14,
//                               color: AppColors.whiteColor,
//
//                             ),
//                             textCapitalization:TextCapitalization.words,
//                             validator: _validateLastName,
//                             decoration: InputDecoration(
//                               hintText: "Please Enter Last Name",
//                               hintStyle: GoogleFonts.roboto(
//                                   fontWeight: FontWeight.w400,
//                                   fontSize: 14,
//                                   color: const Color(0xff969594)),
//                               contentPadding: const EdgeInsets.only(top: 15),
//                               prefixIcon: Padding(
//                                 padding: const EdgeInsets.all(16.0),
//                                 child: Image.asset(
//                                   "assets/images/person.png",
//                                   height: 16,width: 16,
//                                   color: AppColors.whiteColor,
//                                 ),
//                               ),
//                               suffixIcon: Padding(
//                                 padding: const EdgeInsets.all(19.0),
//                                 child: Image.asset(
//                                   "assets/images/pencil.png",
//                                   height: 16,width: 16,
//                                   color: AppColors.whiteColor,
//                                 ),
//                               ),
//                               enabledBorder: const UnderlineInputBorder(
//                                 borderSide: BorderSide(color: AppColors.whiteColor),
//                               ),
//                               focusedBorder: const UnderlineInputBorder(
//                                 borderSide: BorderSide(color: AppColors.whiteColor),
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 20),
//                           TextFormField(
//                             controller: emailController,
//                             enabled: false,
//                             style: GoogleFonts.roboto(
//                                 fontWeight: FontWeight.w400,
//                                 fontSize: 14,
//                                 color: AppColors.whiteColor),
//                             decoration: InputDecoration(
//                                 hintText: emailController.text,
//                                 hintStyle: GoogleFonts.roboto(
//                                     fontWeight: FontWeight.w400,
//                                     fontSize: 14,
//                                     color: const Color(0xff969594)),
//                                 contentPadding: const EdgeInsets.only(top: 14),
//                                 prefixIcon: Padding(
//                                   padding: const EdgeInsets.all(18.0),
//                                   child: Image.asset(
//                                     "assets/images/email.png",
//                                     height: 16,width: 16,
//                                     color: AppColors.whiteColor,
//                                   ),
//                                 ),
//                                 enabledBorder: const UnderlineInputBorder(
//                                   borderSide: BorderSide(color: AppColors.whiteColor),
//                                 ),
//                                 focusedBorder: const UnderlineInputBorder(
//                                   borderSide: BorderSide(color: AppColors.whiteColor),
//                                 ),
//                                 disabledBorder: const UnderlineInputBorder(
//                                   borderSide: BorderSide(color: AppColors.whiteColor),
//                                 )
//                             ),
//                           ),
//                           const SizedBox(
//                             height: 20,
//                           ),
//                           // TextFormField(
//                           //   keyboardType: TextInputType.phone,
//                           //   controller: phoneController,
//                           //   maxLength: 15,
//                           //   validator: _validateMobileNumber,
//                           //   inputFormatters: [
//                           //     FilteringTextInputFormatter.allow(
//                           //         RegExp("[0-9]"))
//                           //   ],
//                           //   enabled: true,
//                           //   style: GoogleFonts.roboto(
//                           //       fontWeight: FontWeight.w400,
//                           //       fontSize: 14,
//                           //       color: AppColors.whiteColor),
//                           //   decoration: InputDecoration(
//                           //     counterText: "",
//                           //     hintText:  "Please Enter Phone Number",
//                           //     hintStyle: GoogleFonts.roboto(
//                           //       fontWeight: FontWeight.w400,
//                           //       fontSize: 14,
//                           //       color: const Color(0xff969594),
//                           //     ),
//                           //     contentPadding: const EdgeInsets.only(top: 15),
//                           //     prefixIcon: Padding(
//                           //       padding: const EdgeInsets.all(15.0),
//                           //       child: Image.asset(
//                           //         "assets/images/phone.png",
//                           //         width: 11,
//                           //         height: 15,
//                           //         color: AppColors.whiteColor,
//                           //       ),
//                           //     ),
//                           //     suffixIcon: Padding(
//                           //       padding: const EdgeInsets.all(19.0),
//                           //       child: Image.asset(
//                           //         "assets/images/pencil.png",
//                           //         height: 16,width: 16,
//                           //         color: AppColors.whiteColor,
//                           //       ),
//                           //     ),
//                           //     enabledBorder: const UnderlineInputBorder(
//                           //       borderSide: BorderSide(color: AppColors.whiteColor),
//                           //     ),
//                           //     focusedBorder: const UnderlineInputBorder(
//                           //       borderSide: BorderSide(color: AppColors.whiteColor),
//                           //     ),
//                           //   ),
//                           // ),
//                           _buildPhoneField(),
//                           const SizedBox(height: 40),
//                           gradientButton(
//                               context: context,
//                               labelText: 'Save',
//                               width: 135,
//                               isLoading: state.status ==  LiveLikeIronMenStatus.updateProfileLoading,
//                               onTap: () {
//                                 if(selectedImage!=null){
//                                   if(_formKey.currentState!.validate()){
//                                     isInternetConnected().then((value) async {
//                                       // String? deviceToken = await FirebaseMessaging.instance.getToken();
//                                       // print("deviceToken = $deviceToken");
//                                       if (value) {
//                                         if(state.status ==  LiveLikeIronMenStatus.updateProfileLoading){
//
//                                         }else{
//                                           // BlocProvider.of<LiveLikeIronMenCubit>(context).updateProfileCall(
//                                           //   image:selectedImage!,
//                                           //   firstNameController.text,
//                                           //   lastNameController.text,
//                                           //   phoneController.text.toString(),
//                                           // );
//                                           BlocProvider.of<LiveLikeIronMenCubit>(context).updateProfileCall(
//                                               firstName: firstNameController.text,
//                                               lastName: lastNameController.text,
//                                               countryCode: countryCode,
//                                               countryIsoCode: countryISOCode,
//                                               phone: phoneController.text.toString(),
//                                               image: selectedImage!
//                                             // firstNameController.text,
//                                             // lastNameController.text,
//                                             // phoneController.text.toString(),
//                                           );
//
//                                         }
//
//                                       } else {
//                                         showToast(message: notConnected);
//                                       }
//                                     });
//                                   }
//                                 }else{
//                                   if(_formKey.currentState!.validate()){
//                                     isInternetConnected().then((value) async {
//                                       // String? deviceToken = await FirebaseMessaging.instance.getToken();
//                                       // print("deviceToken = $deviceToken");
//                                       if (value) {
//                                         // BlocProvider.of<LiveLikeIronMenCubit>(context).updateProfileCall(
//                                         //   firstNameController.text,
//                                         //   lastNameController.text,
//                                         //   phoneController.text.toString(),
//                                         // );
//                                         BlocProvider.of<LiveLikeIronMenCubit>(context).updateProfileCall(
//                                           firstName: firstNameController.text,
//                                           lastName: lastNameController.text,
//                                           countryCode: countryCode,
//                                           countryIsoCode: countryISOCode,
//                                           phone: phoneController.text.toString(),
//                                           // firstNameController.text,
//                                           // lastNameController.text,
//                                           // phoneController.text.toString(),
//                                         );
//                                       } else {
//                                         showToast(message: notConnected);
//                                       }
//                                     });
//                                   }
//                                 }
//
//                               }
//                           ).pOnly(
//                             left: 20,
//                             right: 20,
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//
//   Widget _buildPhoneField() {
//     return IntlPhoneField(
//       controller: phoneController,
//       validator: _validateMobileNumber,
//       style:  GoogleFonts.roboto(
//         fontWeight: FontWeight.w400, fontSize: 16,
//         color: AppColors.whiteColor,),
//       dropdownTextStyle:GoogleFonts.roboto(
//         fontWeight: FontWeight.w400, fontSize: 16,
//         color: AppColors.whiteColor,),
//       keyboardType: TextInputType.number,
//       inputFormatters: [FilteringTextInputFormatter.digitsOnly],
//       disableAutoFillHints : true,
//       cursorColor: Colors.white,
//       dropdownIcon : const Icon(Icons.keyboard_arrow_down,color: Colors.white,),
//       dropdownIconPosition : IconPosition.trailing,
//       // disableLengthCheck:true,
//       // initialCountryCode: 'IN', // Default country code
//       initialCountryCode: countryISOCode, //'US' Default country code
//       showCountryFlag: false,
//       //   autovalidateMode : AutovalidateMode.onUserInteraction,
//       autovalidateMode : AutovalidateMode.disabled,
//       decoration: InputDecoration(
//         hintText: 'Mobile Number',
//         hintStyle: GoogleFonts.roboto(
//           fontWeight: FontWeight.w500, fontSize: 16,
//           color: AppColors.whiteColor,),
//         enabledBorder: const UnderlineInputBorder(
//           borderSide: BorderSide(color: AppColors.whiteColor),
//         ),
//         focusedBorder: const UnderlineInputBorder(
//           borderSide: BorderSide(color: AppColors.whiteColor),
//         ),
//         contentPadding:const EdgeInsets.only(top: 11),
//       ),
//       textInputAction:TextInputAction.next,
//       onChanged: (phone) {
//         setState(() {
//           countryCode = phone.countryCode;
//           countryISOCode = phone.countryISOCode;
//           print("countryISOCode $countryISOCode");
//           print("countryCode $countryCode");
//         });
//         print("hello there");
//         print(phone.completeNumber); // Output the complete number
//       },
//     );
//   }
//
//
//   Future<void> _onRefresh() async{
//     getData();
//   }
//
//   void getData() {
//     isInternetConnected().then((value){
//       if(value == true){
//         BlocProvider.of<LiveLikeIronMenCubit>(context).getProfile1();
//       }
//       else{
//         showToast(message: notConnected);
//       }
//     });
//   }
// }
