// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
// import 'package:live_like_iron_man_flutter/screens/auth/forgot_password.dart';
// import 'package:live_like_iron_man_flutter/screens/auth/login_page.dart';
// import 'package:live_like_iron_man_flutter/screens/auth/signup.dart';
// import 'package:live_like_iron_man_flutter/utils/color.dart';
// import 'package:live_like_iron_man_flutter/utils/constants.dart';
// import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
// import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
// import 'package:pin_code_fields/pin_code_fields.dart';
//
//
// class ResetPassword extends StatefulWidget {
//   final String email;
//   const ResetPassword({super.key, required this.email});
//
//   @override
//   State<ResetPassword> createState() => _ResetPasswordState();
// }
//
// class _ResetPasswordState extends State<ResetPassword> {
//
//
//   TextEditingController newPasswordController = TextEditingController();
//   TextEditingController confirmPasswordController = TextEditingController();
//   bool _isPasswordVisible1 = false;
//   bool _isPasswordVisible2 = false;
//
//   bool isLoading = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return  Scaffold(
//       appBar: ,
//       backgroundColor: AppColors.bgColor,
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.only(top: 65,left: 20,right: 20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               largeText16(context, 'Enter New Password',fontSize: 32,),
//               UiHelper.verticalSpace(height: 26),
//
//               BlocConsumer<LiveLikeIronMenCubit,LiveLikeIronMenState>(
//                 listener: (context,state){
//                   if(state.status == LiveLikeIronMenStatus.resetPasswordLoading){
//                     setState(() {
//                       isLoading = true;
//                     });
//                   }
//                   if(state.status == LiveLikeIronMenStatus.resetPasswordSuccess){
//                     setState(() {
//                       isLoading = false;
//                     });
//                     print("resetpasswordsuccess");
//                     showToast(context: context, message: state.responseData?.response);
//                     Navigator.pushAndRemoveUntil(context,
//                       MaterialPageRoute(builder: (context) => const LoginPage()), (Route<dynamic> route) => false, // Adjust this condition based on your needs
//                     );
//                   }
//                   if(state.status == LiveLikeIronMenStatus.resetPasswordError){
//                     setState(() {
//                       isLoading = false;
//                     });
//                     print("resetpassworderror");
//                     print(state.errorData?.message);
//                     String message = state.errorData?.message ?? state.error ?? "";
//                     showToast(context: context, message: message);
//                   }
//                 },
//                 builder: (context,state){
//                   return Column(
//                     children: [
//                       customTextField(
//                         controller: newPasswordController,
//                         obscureText: !_isPasswordVisible1,
//                         hintText: 'New Password',
//                         suffixIcon: UnconstrainedBox(
//                           child: IconButton(
//                             highlightColor:Colors.transparent,
//                             splashColor: Colors.transparent,
//                             icon: _isPasswordVisible1 ?customImageAsset(imagePath: 'assets/images/eyeShow.png',height: 14,width: 21):
//                             customImageAsset(imagePath: 'assets/images/eyeOff.png',height: 14,width: 21),
//                             onPressed: () {
//                               setState(() {
//                                 _isPasswordVisible1 = !_isPasswordVisible1;
//                               });
//                             },
//                           ),
//                         ),
//                       ),
//                       UiHelper.verticalSpace(height: 20),
//                       customTextField(
//                         controller: confirmPasswordController,
//                         obscureText: !_isPasswordVisible2,
//                         hintText: 'Confirm Password',
//                         suffixIcon: UnconstrainedBox(
//                           child: IconButton(
//                             highlightColor:Colors.transparent,
//                             splashColor: Colors.transparent,
//                             icon: _isPasswordVisible2 ?customImageAsset(imagePath: 'assets/images/eyeShow.png',height: 14,width: 21):
//                             customImageAsset(imagePath: 'assets/images/eyeOff.png',height: 14,width: 21),
//                             onPressed: () {
//                               setState(() {
//                                 _isPasswordVisible2 = !_isPasswordVisible2;
//                               });
//                             },
//                           ),
//                         ),
//                       ),
//                       UiHelper.verticalSpace(height: 36),
//                       commonButton(context: context,
//                         labelText: 'Save Password',
//                         isLoading: state.status ==  LiveLikeIronMenStatus.resetPasswordLoading,
//                         onTap: () async {
//                           RegExp passwordRegExp =
//                           RegExp(passwordPattern.trim());
//                           if (newPasswordController.text.isEmpty) {
//                             showToast(
//                                 context: context,
//                                 message: EMPTY_PASSWORD_VALIDATION);
//                           } else if (newPasswordController.text.length < 8 ) {
//                             showToast(
//                                 context: context,
//                                 message: PASSWORD_LENGTH_VALIDATION);
//                           } else if (!passwordRegExp
//                               .hasMatch(newPasswordController.text)) {
//                             showToast(
//                                 context: context,
//                                 message: PASSWORD_LENGTH_VALIDATION);
//                           }
//                           else if (confirmPasswordController.text.isEmpty) {
//                             showToast(
//                                 context: context,
//                                 message:
//                                 EMPTY_CONFIRM_PASSWORD_VALIDATION);
//                           } else if (newPasswordController.text !=
//                               confirmPasswordController.text) {
//                             showToast(
//                               context: context,
//                               message: MATCHING_PASSWORD_VALIDATION,
//                             );
//                           }
//                           else{
//                             print("widget.email");
//                             print(widget.email);
//
//                             isInternetConnected().then((value){
//                               if(value == true){
//                                 Map<String,dynamic> resetDetails = {
//                                   "email": widget.email,
//                                   "new_password": newPasswordController.text.toString(),
//                                   "confirm_password": confirmPasswordController.text.toString(),
//                                 };
//                                 BlocProvider.of<LiveLikeIronMenCubit>(context).resetPassword(resetDetails);
//                               }
//                               else{
//
//                               }
//                             });
//                           }
//                         },
//                       ),
//                     ],
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }