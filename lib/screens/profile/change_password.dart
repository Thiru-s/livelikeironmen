import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/shared_preference.dart';
import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
import '../../utils/color.dart';
import '../../utils/constants.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({Key? key}) : super(key: key);

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
 }

class _ChangePasswordState extends State<ChangePassword> {

  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  bool _isPasswordVisible1 = false;
  bool _isPasswordVisible2 = false;
  bool _isPasswordVisible3 = false;

  bool isLoading = false;

   String? token;
  String email = "";

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    token = PreferenceManager.getStringValue(key: "token") ?? "";
    print("token $token");
    print(token);
    email = PreferenceManager.getStringValue(key: "email") ?? "";
    print("email $email");
    print(email);
    super.initState();
  }
  String? _validateOldPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter old password';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return EMPTY_CONFIRM_PASSWORD_VALIDATION;
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }

    if (newPasswordController.text !=
        confirmPasswordController.text){
      return "New Password And Confirm Password Must Match";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: commonAppBar(context: context, data: ""),
      body: Padding(
        padding: const EdgeInsets.only(top: 65,left: 20,right: 20),
        child: Column(
          children: [
            BlocConsumer<LiveLikeIronMenCubit,LiveLikeIronMenState>(
              listener: (context,state){
                if(state.status == LiveLikeIronMenStatus.changePasswordLoading){
                  setState(() {
                    isLoading = true;
                  });
                }
                if(state.status == LiveLikeIronMenStatus.changePasswordSuccess){
                  setState(() {
                    isLoading = false;
                  });
                  showToast(context: context, message: state.responseData?.response);
                  Navigator.pop(context);
                }
                if(state.status == LiveLikeIronMenStatus.changePasswordError){
                  setState(() {
                    isLoading = false;
                  });
                  print("changepassworderror");
                  print(state.errorData?.message);
                  String message = state.errorData?.message ?? state.error ?? "";
                  showToast(context: context, message: message);
                  if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
                    AppConstants.moveToLoginScreen(context);
                  }
                }
              },
              builder: (context,state){
                return Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      largeText16(context, 'Change Password',fontSize: 32,),
                      UiHelper.verticalSpace(height: 20),
                      customTextField1(
                        controller: oldPasswordController,
                        obscureText: !_isPasswordVisible3,
                        hintText: 'Old Password',
                          maxLength: 16,
                          suffixIcon: UnconstrainedBox(
                          child: IconButton(
                            highlightColor:Colors.transparent,
                            splashColor: Colors.transparent,
                            icon: _isPasswordVisible3 ?
                            customImageAsset(imagePath: 'assets/images/eyeShow.png',height: 14,width: 21):
                            customImageAsset(imagePath: 'assets/images/eyeOff.png',height: 14,width: 21),
                            onPressed: () {
                              setState(() {
                                _isPasswordVisible3 = !_isPasswordVisible3;
                              });
                            },
                          ),
                        ),
                        validator: _validateOldPassword
                      ),
                      UiHelper.verticalSpace(height: 20),
                      customTextField1(
                        controller: newPasswordController,
                        obscureText: !_isPasswordVisible1,
                        hintText: 'New Password',
                        maxLength: 16,
                        suffixIcon: UnconstrainedBox(
                          child: IconButton(
                            highlightColor:Colors.transparent,
                            splashColor: Colors.transparent,
                            icon: _isPasswordVisible1 ?customImageAsset(imagePath: 'assets/images/eyeShow.png',height: 14,width: 21):
                            customImageAsset(imagePath: 'assets/images/eyeOff.png',height: 14,width: 21),
                            onPressed: () {
                              setState(() {
                                _isPasswordVisible1 = !_isPasswordVisible1;
                              });
                            },
                          ),
                        ),
                        validator: _validatePassword
                      ),
                      UiHelper.verticalSpace(height: 20),
                      customTextField1(
                        controller: confirmPasswordController,
                        obscureText: !_isPasswordVisible2,
                        hintText: 'Confirm Password',
                        maxLength: 16,
                        suffixIcon: UnconstrainedBox(
                          child: IconButton(
                            highlightColor:Colors.transparent,
                            splashColor: Colors.transparent,
                            icon: _isPasswordVisible2 ?customImageAsset(imagePath: 'assets/images/eyeShow.png',height: 14,width: 21):
                            customImageAsset(imagePath: 'assets/images/eyeOff.png',height: 14,width: 21),
                            onPressed: () {
                              setState (() {
                                _isPasswordVisible2 = !_isPasswordVisible2;
                              });
                            },
                          ),
                        ),
                        validator: _validateConfirmPassword
                      ),
                      UiHelper.verticalSpace(height: 36),
                      commonButton(
                          context: context, labelText: 'Update Password',
                          isLoading: state.status ==  LiveLikeIronMenStatus.changePasswordLoading,
                          onTap: (){
                            // RegExp passwordRegExp = RegExp(passwordPattern.trim());
                            // if (oldPasswordController.text.isEmpty){
                            // showToast(context: context, message: EMPTY_OLD_PASSWORD_VALIDATION,);
                            // }
                            // else if (!passwordRegExp.hasMatch(newPasswordController.text)) {
                            //   showToast(context: context, message: PASSWORD_LENGTH_VALIDATION);
                            // }
                            // else if (newPasswordController.text.length < 8 ||
                            //     newPasswordController.text.length > 16) {
                            //   showToast(context: context, message: PASSWORD_LENGTH_VALIDATION);
                            // }
                            // else if (newPasswordController.text.isEmpty){
                            //   showToast(
                            //       context: context,
                            //       message:
                            //       EMPTY_NEW_PASSWORD_VALIDATION);
                            // }
                            // else if (confirmPasswordController.text.isEmpty){
                            //   showToast(
                            //       context: context,
                            //       message:
                            //       CONFIRM_PASSWORD_VALIDATION);
                            // }
                            // else if (newPasswordController.text !=
                            // confirmPasswordController.text) {
                            // showToast(
                            // context: context,
                            // message: MATCHING_PASSWORD_VALIDATION,
                            //   );
                            // }
                            // else{
                            if(_formKey.currentState!.validate()){
                              isInternetConnected().then((value){
                                if(value = true){
                                  Map<String,dynamic> changePasswordDetails = {
                                    "email": email,  // Add email here
                                    "old_password": oldPasswordController.text.toString(),
                                    "new_password": newPasswordController.text.toString(),
                                    "confirm_new_password": confirmPasswordController.text.toString(),
                                  };
                                  BlocProvider.of<LiveLikeIronMenCubit>(context).changePassword(
                                    changePasswordDetails,
                                    token??"",
                                  );
                                }
                                else{
                                  showToast(message: notConnected);
                                }
                              }
                              );
                            }

                            // }
                          }
                          ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
