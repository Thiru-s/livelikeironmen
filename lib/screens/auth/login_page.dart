
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/login_response.dart';
import 'package:live_like_iron_man_flutter/screens/auth/forgot_password.dart';
import 'package:live_like_iron_man_flutter/screens/auth/otp_verification.dart';
import 'package:live_like_iron_man_flutter/screens/auth/signup.dart';
import 'package:live_like_iron_man_flutter/screens/welcome/welcome.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/constants.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/shared_preference.dart';
import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  bool verifiedUser = false;

  String token = "";
  final _formKey = GlobalKey<FormState>();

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

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 65, left: 20, right: 20),
            child: Column(
              children: [
                // InkWell(
                //   onTap: () {
                //     Navigator.of(context)
                //         .push(MaterialPageRoute(builder: (context) {
                //       return LoginPage2();
                //     }));
                //   },
                //   child: Container(
                //     width: 50,
                //     height: 50,
                //     color: Colors.grey,
                //   ),
                // ),
                BlocConsumer<LiveLikeIronMenCubit, LiveLikeIronMenState>(
                  listener: (context, state) async {
                    if (state.status == LiveLikeIronMenStatus.loginSuccess) {
                      LoginResponse loginResponse =
                          state.responseData?.response as LoginResponse;
                      showToast(
                        context: context,
                        message: loginResponse.message.toString(),
                      );
                      token = loginResponse.data?.token.toString() ?? "";
                      verifiedUser = loginResponse.data!.isVerifiedUser!;
                      PreferenceManager.insertValue(
                          key: TOKEN,
                          value: loginResponse.data?.token.toString());
                      PreferenceManager.insertValue(
                          key: "email", value: emailController.text.toString());
                      PreferenceManager.insertValue(
                          key: "firstName",
                          value: loginResponse.data?.firstName.toString());
                      PreferenceManager.insertValue(
                          key: "phone",
                          value: loginResponse.data?.phone.toString());
                      PreferenceManager.insertValue(
                          key: "lastname",
                          value: loginResponse.data?.lastName.toString());
                      // PreferenceManager.insertValue(key: "profileImageUrl", value: "$BASEURL/${loginResponse.data?.profileUrl??''}");
                      PreferenceManager.insertValue(
                          key: "profileImageUrl",
                          value: "${loginResponse.data?.profileUrl ?? ''}");
                      PreferenceManager.insertValue(
                          key: "userId",
                          value: loginResponse.data?.id.toString() ?? '');
                      PreferenceManager.insertValue(key: "storeUrl", value: loginResponse.data?.storeUrl.toString() ?? '');
                      if (verifiedUser) {
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const Welcome()));
                      } else {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => OTPVerification(
                                    token: token,
                                    screenFrom: "login",
                                    email: emailController.text.toString().toLowerCase(),
                                  )),
                        );
                      }
                    }
                    if (state.status == LiveLikeIronMenStatus.loginError) {
                      print("loginerror");
                      print(state.errorData?.message);
                      String message = state.errorData?.message ?? state.error ?? "";
                      showToast(context: context, message: message);
                    }
                  },
                  builder: (context, state) {
                    return Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          customImageAsset(
                              imagePath: 'assets/images/loginLogo.png',
                              height: 225,
                              width: 259),
                          UiHelper.verticalSpace(height: 26),
                          largeText16(context, 'Sign In', fontSize: 32),
                          UiHelper.verticalSpace(height: 20),
                          customTextField1(
                            hintText: "E-mail Address",
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.done,
                            textCapitalization:TextCapitalization.none,
                            validator: _validateEmail,
                          ),
                          UiHelper.verticalSpace(height: 16),
                          customTextField1(
                            controller: passwordController,
                            obscureText: !_isPasswordVisible,
                            hintText: 'Password',
                            suffixIcon: UnconstrainedBox(
                              child: IconButton(
                                highlightColor: Colors.transparent,
                                splashColor: Colors.transparent,
                                icon: _isPasswordVisible
                                    ? customImageAsset(
                                        imagePath: 'assets/images/eyeShow.png',
                                        height: 14,
                                        width: 21)
                                    : customImageAsset(
                                        imagePath: 'assets/images/eyeOff.png',
                                        height: 14,
                                        width: 21),
                                onPressed: () {
                                  setState(() {
                                    _isPasswordVisible = !_isPasswordVisible;
                                  });
                                },
                              ),
                            ),
                            validator: _validatePassword
                          ),
                          UiHelper.verticalSpace(height: 32),
                          commonButton(
                            context: context,
                            labelText: 'Sign In',
                            isLoading: state.status ==
                                LiveLikeIronMenStatus.loginLoading,
                            onTap: () async {
                              String? deviceToken = "";
                                if(_formKey.currentState!.validate()){
                                  isInternetConnected().then((value) async {
                                    // await Firebase.initializeApp();
                                    // if (Platform.isIOS) {
                                    //   deviceToken = await FirebaseMessaging.instance.getAPNSToken();
                                    //   // if (apnsToken != null) {
                                    //   //   await FirebaseMessaging.subscribeToTopic(personID);
                                    //   // } else {
                                    //   //
                                    //   //   apnsToken = await _firebaseMessaging.getAPNSToken();
                                    //   //   if (apnsToken != null) {
                                    //   //     await _firebaseMessaging.subscribeToTopic(personID);
                                    //   //   }
                                    //   // }
                                    // }else{
                                      deviceToken = await FirebaseMessaging.instance.getToken();
                                    //   print("deviceToken = $deviceToken");
                                    // }

                                    if (value == true) {
                                      Map<String, dynamic> loginDetails = {
                                        "email": emailController.text.toString().toLowerCase(),
                                        "password":
                                        passwordController.text.toString(),
                                        "device_token":deviceToken
                                      };
                                      BlocProvider.of<LiveLikeIronMenCubit>(
                                          context)
                                          .logInCall(loginDetails, token);
                                    } else {
                                      showToast(message: notConnected);
                                    }
                                  });
                                }

                            },
                          ),
                          UiHelper.verticalSpace(height: 26),
                          Align(
                              alignment: Alignment.centerRight,
                              child: MyInkWell(
                                  onTap: () async {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(builder: (context) {
                                      return const ForgotPassword();
                                    }));
                                  },
                                  child: largeText16(
                                      context, 'Forgot password?',
                                      fontWeight: FontWeight.w500))),
                          UiHelper.verticalSpace(height: 70),
                          Text.rich(
                            maxLines: 2,
                            TextSpan(
                              text: 'Don’t have an account? ',
                              style: GoogleFonts.roboto(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: AppColors.whiteColor,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Sign Up',
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () async {
                                      Navigator.push(context,
                                          MaterialPageRoute(builder: (context) {
                                        return const Signup();
                                      }));
                                    },
                                  style: GoogleFonts.roboto(
                                    decoration: TextDecoration.underline,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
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
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
