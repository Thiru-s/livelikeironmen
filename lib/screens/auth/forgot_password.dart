import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/forgot_password_response.dart';
import 'package:live_like_iron_man_flutter/screens/auth/login_page.dart';
import 'package:live_like_iron_man_flutter/screens/auth/otp_verification.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/constants.dart';
import 'package:live_like_iron_man_flutter/utils/custom_appbar1.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/strings.dart';
import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool isLoading = false;
  String token = "";

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    final emailRegExp = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegExp.hasMatch(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar:CustomAppBar1(
        titleFontSize: 21,
        // fontWeight: FontWeight.w800,
        title: '',
        onTap: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const LoginPage()),
                (Route<dynamic> route) => false,
          );
        },
      ),
      backgroundColor: AppColors.bgColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(left: 20,right: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              largeText16(context, 'Forgot Password',fontSize: 32,),
              UiHelper.verticalSpace(height: 16),
              mediumText14(context, 'Please Enter the registered Email Address',fontSize: 16,fontWeight: FontWeight.w400),
              UiHelper.verticalSpace(height: 50),
             /* Container(
                child: Center(child: Text('Thiru')),
                height: 50,
                width: 135,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF000000).withOpacity(0.65),
                      offset: Offset(0, 4),   // Adjust the offset to cast the shadow downwards
                    ),
                    BoxShadow(
                      color: Colors.white,
                      spreadRadius: -5.0,
                      blurRadius: 20.0,
                    ),
                    BoxShadow(
                      color: Colors.white,
                      spreadRadius: -5.0,
                      blurRadius: 20.0,
                    ),
                    *//*   BoxShadow(
                            color: Colors.white70,
                            spreadRadius: -5.0,
                            blurRadius: 10.0,
                          ),
                          BoxShadow(
                            color: Colors.white70,
                            spreadRadius: -5.0,
                            blurRadius: 10.0,
                          ),
                          BoxShadow(
                            color: Colors.white70,
                            spreadRadius: -5.0,
                            blurRadius: 20.0,
                          ),*//*
                  ],
                ),
              ),*/
              Container(
                padding: const EdgeInsets.only(top:40,left: 30,right: 30),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BlocConsumer<LiveLikeIronMenCubit,LiveLikeIronMenState>(
                      listener: (context,state){
                        if(state.status == LiveLikeIronMenStatus.forgotPasswordLoading){
                          setState(() {
                            isLoading = true;
                          });
                        }
                        if(state.status == LiveLikeIronMenStatus.forgotPasswordSuccess){
                          setState(() {
                            isLoading = false;
                          });
                          print("forgotpasswordsuccess");
                          ForgotPasswordResponse forgotPasswordResponse = state.responseData?.response as ForgotPasswordResponse;
                          showToast(message: forgotPasswordResponse.message.toString());
                          token = forgotPasswordResponse.data?.token.toString() ?? "";
                          print("token in forgot password = $token");
                          // print(token);
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context){
                            return OTPVerification(token: token, screenFrom: "forgot", email: emailController.text.toString());
                          }));
                        }
                        if(state.status == LiveLikeIronMenStatus.forgotPasswordError){
                          setState(() {
                            isLoading = false;
                          });
                          print("forgotpassworderror");
                          print(state.errorData?.message);
                          String message = state.errorData?.message ?? state.error ?? "";
                          showToast(context: context, message: message);
                        }
                      },
                      builder: (context,state){
                        return Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              customTextFieldWhite(hintText:"E-mail Address",controller: emailController,
                                  keyboardType: TextInputType.emailAddress,hintFontColor: const Color(0xff7D7D7D),
                                  textInputAction:TextInputAction.done,hintFontWeight: FontWeight.w500,hintFontSize: 16,textFontColor: const Color(0xff000000),textFontSize: 16,
                                  validator: _validateEmail
                                  ),
                              const SizedBox(height: 40,),
                              Center(child: shadowButton(context: context,
                                title: 'Submit',
                                fontSize: 16,
                                isLoading: state.status ==  LiveLikeIronMenStatus.forgotPasswordLoading,
                                onTap: () async {
                                  // RegExp emailRegExp =
                                  // RegExp(emailPattern.trim());
                                  // if (emailController.text.isEmpty) {
                                  //   showToast(
                                  //       context: context,
                                  //       message: EMPTY_EMAIL_VALIDATION);
                                  // } else if (!emailRegExp
                                  //     .hasMatch(emailController.text)) {
                                  //   showToast(
                                  //       context: context,
                                  //       message: VALID_EMAIL_VALIDATION);
                                  // }
                                  // else{
                                  if(_formKey.currentState!.validate()){

                                      isInternetConnected().then((value){
                                      if(value){
                                        BlocProvider.of<LiveLikeIronMenCubit>(context).forgotPassword(
                                          emailController.text.toString(),
                                        );
                                      }
                                      else{
                                        showToast(message: Strings.noInternetConnection);
                                      }
                                    });
                                  }
                                },
                              )
                              ),
                              const SizedBox(height: 40),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              UiHelper.verticalSpace(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}