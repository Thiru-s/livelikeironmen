
import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/sign_up_response.dart';
import 'package:live_like_iron_man_flutter/screens/auth/login_page.dart';
import 'package:live_like_iron_man_flutter/screens/auth/otp_verification.dart';
import 'package:live_like_iron_man_flutter/screens/profile/about_us.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import '../../utils/constants.dart';
class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {

  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();


  bool _isPasswordVisible1 = false;
  bool _isPasswordVisible2 = false;

  String countryCode = "";
  String countryISOCode = ""; ///USA - "US" , India - "IN"
  String token = "";

  bool _isChecked = false;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? _validateFirstName(String? value) {
    RegExp regex = RegExp(r'^[a-zA-Z ]+$');
    if(firstNameController.text.isEmpty){
      return "Please Enter First Name";
    }
    if (!regex
        .hasMatch(firstNameController.text)) {
      return VALID_NAME_VALIDATION;
    }
    return null;
  }

  String? _validateLastName(String? value) {
    RegExp regex = RegExp(r'^[a-zA-Z ]+$');
    if(lastNameController.text.isEmpty){
      return EMPTY_LASTNAME_VALIDATION;
    }
    if (!regex
        .hasMatch(lastNameController.text)) {
      return "Please Enter Correct Last Name";
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return EMPTY_EMAIL_VALIDATION;
    }
    final emailRegExp = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegExp.hasMatch(value)) {
      return VALID_EMAIL_VALIDATION;
    }
    return null;
  }

  FutureOr<String?> _validateMobileNumber(value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your phone number';
    }
    final phoneRegExp = RegExp(r'^\+?1?\d{9,15}$');
    if (!phoneRegExp.hasMatch(value)) {
      return 'Please enter a valid phone number';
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

    if (passwordController.text !=
        confirmPasswordController.text){
      return MATCHING_PASSWORD_VALIDATION;
    }
    return null;
  }



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 100,left: 20,right: 20),
            child: Column(
              children: <Widget>[
                  BlocConsumer<LiveLikeIronMenCubit,LiveLikeIronMenState>(
                    listener: (context,state){
                       if (state.status == LiveLikeIronMenStatus.signUpSuccess){
                        SignUpResponse signUpResponse = state.responseData?.response as SignUpResponse;
                        // showToast(context: context, message: signUpResponse.message ?? "");
                        token= signUpResponse.data?.token.toString() ?? "";
                        print(token);
                        _clearDat();
                        Navigator.push(context, MaterialPageRoute(builder: (BuildContext context){
                          return OTPVerification(token: token.toString(), screenFrom: "signup", email: emailController.text.toString(),);
                        }));
                      }
                      else if (state.status == LiveLikeIronMenStatus.signUpError){
                        print(state.errorData?.message);
                        String message = state.errorData?.message ?? state.error ?? "";
                        showToast(context: context, message: message);
                      }
                    },
                    builder: (context,state){
                      return SingleChildScrollView(
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              largeText16(context, 'Sign Up',fontSize: 32,),
                              UiHelper.verticalSpace(height: 20),
                              customTextField1(hintText:"First Name",controller: firstNameController,
                                textCapitalization: TextCapitalization.words,
                                inputFormatters: <TextInputFormatter>[
                                  FilteringTextInputFormatter.allow(RegExp("[a-z A-Z]")),],
                                textInputAction:TextInputAction.next,
                              validator: _validateFirstName),
                              UiHelper.verticalSpace(height: 16),
                              customTextField1(hintText:"Last Name",controller: lastNameController,
                                textCapitalization: TextCapitalization.words,
                                inputFormatters: <TextInputFormatter>[
                                  FilteringTextInputFormatter.allow(RegExp("[a-z A-Z]")),],
                                textInputAction:TextInputAction.next,
                              validator: _validateLastName),
                              UiHelper.verticalSpace(height: 16),
                              customTextField1(hintText:"E-mail Address",controller: emailController,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction:TextInputAction.next,
                              textCapitalization: TextCapitalization.none,
                              validator: _validateEmail),
                              UiHelper.verticalSpace(height: 6),
                              _buildPhoneField(),
                              UiHelper.verticalSpace(height: 16),
                              customTextField1(
                                controller: passwordController,
                                obscureText: !_isPasswordVisible1,
                                hintText: 'Password',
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
                                textInputAction:TextInputAction.next,
                                validator: _validatePassword
                              ),
                              UiHelper.verticalSpace(height: 18),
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
                                      setState(() {
                                        _isPasswordVisible2 = !_isPasswordVisible2;
                                      });
                                    },
                                  ),
                                ),
                                textInputAction:TextInputAction.done,
                                validator: _validateConfirmPassword
                              ),
                              UiHelper.verticalSpace(height: 32),
                              Row(
                                children: [
                                  SizedBox(
                                    height: 20,width: 20,
                                    child: Transform.scale(
                                      scale: 1.1,
                                      child: Checkbox(
                                        value: _isChecked,
                                        onChanged: (bool? value) {
                                          setState(() {
                                            _isChecked = value ?? false;
                                          });
                                        },
                                        activeColor:Colors.transparent,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(2.0),
                                        ),
                                        side: MaterialStateBorderSide.resolveWith(
                                              (states) => const BorderSide(width: 2.0, color: AppColors.whiteColor),
                                        ),
                                      ),
                                    ),
                                  ),
                                  UiHelper.horizontalSpace(width: 12),
                                  InkWell(
                                      onTap: (){
                                        pushScreen(context, withNavBar: false,
                                          screen:  const AboutUs(screenFrom: AppConstants.termsAndCondition,),
                                          pageTransitionAnimation: PageTransitionAnimation.cupertino,
                                        );
                                      },
                                      child: largeText16(context, 'I agree with terms & conditions',fontWeight: FontWeight.w500)),
                                ],
                              ),
                              UiHelper.verticalSpace(height: 32),
                              commonButton(
                                context: context,
                                labelText: 'Sign Up',
                                isLoading: state.status == LiveLikeIronMenStatus.signUpLoading,
                                onTap: () async {

                                  if (_formKey.currentState!.validate()) {
                                    // Process the form submission (e.g., send login request)

                                    isInternetConnected().then((value){
                                      if(value == true){
                                       /* if (mobileNumberController.text.isEmpty) {
                                          showToast(
                                              context: context,
                                              message: EMPTY_PHONE_NUMBER_VALIDATION);
                                        }else*/ if (_isChecked == false) {
                                          showToast(context: context, message: TNC);

                                        }else{
                                          Map<String,dynamic> signUpDetails = {
                                            "first_name": firstNameController.text.toString(),
                                            "last_name": lastNameController.text.toString(),
                                            "country_code": countryCode,
                                            "country_description": countryISOCode,
                                            "email":  emailController.text.toString().toLowerCase(),
                                            "phone": mobileNumberController.text.toString(),
                                            "password": passwordController.text.toString(),
                                            "confirm_password": confirmPasswordController.text.toString(),
                                          };
                                          if(state.status == LiveLikeIronMenStatus.signUpLoading){

                                          }else{
                                            BlocProvider.of<LiveLikeIronMenCubit>(context).signUp(
                                              signUpDetails,
                                              token,
                                            );
                                          }
                                        }
                                      }
                                      else{
                                        showToast(message: notConnected);
                                      }
                                    });
                                  }
                                else if (_isChecked == false) {
                                  showToast(context: context, message: TNC);

                                }
                                else{

                                }
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                UiHelper.verticalSpace(height: 32),
                Text.rich(
                  maxLines: 2,
                  TextSpan(
                    text: 'Already have an account? ',
                    style: GoogleFonts.roboto(
                      fontWeight: FontWeight.w600, fontSize: 16,
                      color: AppColors.whiteColor),
                    children: [
                      TextSpan(
                        text: 'Sign In',
                        recognizer: TapGestureRecognizer()
                          ..onTap = () async {
                            Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) {return const LoginPage();
                                })
                            );
                          },
                        style:GoogleFonts.roboto(
                          decoration: TextDecoration.underline,
                          fontWeight: FontWeight.w600, fontSize: 16,
                          color: AppColors.whiteColor,
                          decorationColor: Colors.white,
                          decorationThickness: 1,
                        ),
                      ),
                    ],
                  ),
                ),
               ],
            ),
          ),
        ),
      ),
    );
  }
  Widget _buildPhoneField() {
    return IntlPhoneField(

      controller: mobileNumberController,
      // validator: _validateMobileNumber,
      validator: null,
      style:  GoogleFonts.roboto(
        fontWeight: FontWeight.w400, fontSize: 16,
        color: AppColors.whiteColor,),
      dropdownTextStyle:GoogleFonts.roboto(
        fontWeight: FontWeight.w400, fontSize: 16,
        color: AppColors.whiteColor,),
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      disableAutoFillHints : true,
      cursorColor: Colors.white,
      dropdownIcon : const Icon(Icons.keyboard_arrow_down,color: Colors.white,),
      dropdownIconPosition : IconPosition.trailing,
      initialCountryCode: 'US', // Default country code
      showCountryFlag: false,
      autovalidateMode : AutovalidateMode.disabled,
      decoration: InputDecoration(
        hintText: 'Mobile Number',
        hintStyle: GoogleFonts.roboto(
          fontWeight: FontWeight.w500, fontSize: 16,
          color: AppColors.whiteColor,),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.whiteColor),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.whiteColor),
        ),
        contentPadding:const EdgeInsets.only(top: 11),
      ),
      textInputAction:TextInputAction.next,
      onChanged: (phone) {
        setState(() {
          countryCode = phone.countryCode;
          countryISOCode = phone.countryISOCode;
          print("countryISOCode $countryISOCode");
          print("countryCode $countryCode");
        });
        print("hello there");
        print(phone.completeNumber); // Output the complete number
      },
    );
  }

  void _clearDat() {
    firstNameController.text = "";
    lastNameController.text = "";
    // emailController.text = "";
    mobileNumberController.text = "";
    passwordController.text = "";
    confirmPasswordController.text = "";
    _isChecked = false;
  }
}

