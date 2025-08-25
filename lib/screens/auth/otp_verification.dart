import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/emailverify_otp_response.dart';
import 'package:live_like_iron_man_flutter/model/resend_otp_response.dart';
import 'package:live_like_iron_man_flutter/model/verify_user_response.dart';
import 'package:live_like_iron_man_flutter/screens/auth/login_page.dart';
import 'package:live_like_iron_man_flutter/screens/auth/reset_password.dart';
import 'package:live_like_iron_man_flutter/screens/welcome/welcome.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/constants.dart';
import 'package:live_like_iron_man_flutter/utils/custom_appbar1.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/shared_preference.dart';
import 'package:live_like_iron_man_flutter/utils/strings.dart';
import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:velocity_x/velocity_x.dart';

class OTPVerification extends StatefulWidget {
  final String token;
  final String screenFrom;
  final String email;
  const OTPVerification(
      {super.key,
      required this.token,
      required this.screenFrom,
      required this.email});

  @override
  State<OTPVerification> createState() => _OTPVerificationState();
}

class _OTPVerificationState extends State<OTPVerification> {
  TextEditingController textEditingController = TextEditingController();
  StreamController<ErrorAnimationType>? errorController;
  bool hasError = false;
  String currentText = "";
  final formKey = GlobalKey<FormState>();

  String phoneNumber = "";
  bool isLoading = false;
  bool isLoading1 = false;
  String resendToken = "";
  String resendToken1 = "";

  bool isResendOtpClicked = true;
  int _secondsRemaining = 30; // Timer duration
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer(); // Start timer when the widget loads
  }

  void _startTimer() {
    setState(() {
      isResendOtpClicked = true;
      _secondsRemaining = 30;
    });

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        timer.cancel();
        setState(() {
          isResendOtpClicked = false; // Enable button after timer ends
        });
      }
    });
  }

  void _resendOtp() {
    isInternetConnected().then((value) {
      if (value) {
        if (widget.screenFrom == UiHelper.SIGNUP) {
          // _startTimer(); // Start timer when resend is clicked
          BlocProvider.of<LiveLikeIronMenCubit>(context).resendOtp2(widget.email, resendOtpToken: '');
        } else {
          BlocProvider.of<LiveLikeIronMenCubit>(context).resendOtp(widget.email, resendOtpToken: "");
        }
      } else {
        showToast(message: Strings.noInternetConnection);
      }
    });
  }

  @override
  void dispose() {
    errorController?.close();
    _timer?.cancel(); // Cancel timer to prevent memory leaks
    textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true, //When false, blocks the current route from being popped.
      onPopInvoked: (didPop) {},
      child: Scaffold(
        appBar: CustomAppBar1(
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
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  largeText16(context, 'OTP Verification', fontSize: 32),
                  UiHelper.verticalSpace(height: 16),
                  mediumText14(context, 'OTP is send to your registered Email',
                      fontSize: 16, fontWeight: FontWeight.w400),
                  UiHelper.verticalSpace(height: 50),
                  Container(
                    padding: const EdgeInsets.only(
                        top: 50, left: 30, right: 30, bottom: 40),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        BlocConsumer<LiveLikeIronMenCubit,
                            LiveLikeIronMenState>(
                          listener: (context, state) {
                            print("state status = ${state.status}");
                            if (widget.screenFrom == UiHelper.SIGNUP) {
                              if (state.status ==
                                  LiveLikeIronMenStatus.verifyUserLoading) {
                                setState(() {
                                  isLoading = true;
                                });
                              }
                            }

                            if (widget.screenFrom == UiHelper.FORGOT) {
                              if (state.status ==
                                  LiveLikeIronMenStatus.emailVerifyLoading) {
                                setState(() {
                                  isLoading1 = true;
                                });
                              }
                              if (state.status ==
                                  LiveLikeIronMenStatus.emailVerifySuccess) {
                                setState(() {
                                  isLoading1 = false;
                                });
                                EmailVerifyOtpResponse emailVerifyOtpResponse =
                                    state.responseData?.response
                                        as EmailVerifyOtpResponse;
                                showToast(
                                    context: context,
                                    message: emailVerifyOtpResponse.message
                                        .toString());
                                Navigator.pushReplacement(context,
                                    MaterialPageRoute(
                                        builder: (BuildContext context) {
                                  return ResetPassword(email: widget.email);
                                }));
                              }
                              if (state.status ==
                                  LiveLikeIronMenStatus.emailVerifyError) {
                                setState(() {
                                  isLoading1 = false;
                                });
                                print(state.errorData?.message);
                                String message = state.errorData?.message ??
                                    state.error ??
                                    "";
                                showToast(context: context, message: message);
                              }

                              if (state.status ==
                                  LiveLikeIronMenStatus.resendOtpLoading) {
                                setState(() {
                                  isLoading = true;
                                });
                              }
                              if (state.status ==
                                  LiveLikeIronMenStatus.resendOtpSuccess) {
                                setState(() {
                                  isLoading = true;
                                });
                                print("resendsuccess");
                                ResendOtpResponse resendOtpResponse = state
                                    .responseData
                                    ?.response as ResendOtpResponse;
                                showToast(
                                    message:
                                        resendOtpResponse.message.toString());
                                resendToken =
                                    resendOtpResponse.data!.token.toString();
                              }
                              if (state.status ==
                                  LiveLikeIronMenStatus.resendOtpError) {
                                setState(() {
                                  isLoading = true;
                                });
                                print("resenderror");
                                print(state.errorData?.message);
                                String message = state.errorData?.message ??
                                    state.error ??
                                    "";
                                showToast(context: context, message: message);
                              }
                            }

                            if (widget.screenFrom == UiHelper.LOGIN) {
                              if (state.status ==
                                  LiveLikeIronMenStatus.verifyUserLoading) {
                                setState(() {
                                  isLoading = true;
                                });
                              }
                              if (state.status ==
                                  LiveLikeIronMenStatus.verifyUserSuccess) {
                                setState(() {
                                  isLoading = false;
                                });
                                print("verifyotpsuccess");
                                VerifyUserResponse verifyUserResponse = state
                                    .responseData
                                    ?.response as VerifyUserResponse;
                                showToast(
                                    message:
                                        verifyUserResponse.message.toString());
                                /* Navigator.pushReplacement(context,
                                 MaterialPageRoute(builder: (context) => Welcome()));*/
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => const LoginPage()),
                                  (Route<dynamic> route) => false,
                                );
                              }
                              if (state.status ==
                                  LiveLikeIronMenStatus.verifyUserError) {
                                setState(() {
                                  isLoading = false;
                                });
                                print(state.errorData?.message);
                                String message = state.errorData?.message ??
                                    state.error ??
                                    "";
                                showToast(context: context, message: message);
                              }

                              if (state.status ==
                                  LiveLikeIronMenStatus.resendOtpLoading) {
                                setState(() {
                                  isLoading = true;
                                });
                              }

                              if (state.status ==
                                  LiveLikeIronMenStatus.resendOtpSuccess) {
                                // setState(() {
                                //   isLoading = true;
                                // });
                                print("resendsuccess");
                                ResendOtpResponse resendOtpResponse = state
                                    .responseData
                                    ?.response as ResendOtpResponse;
                                showToast(
                                    message:
                                        resendOtpResponse.message.toString());
                                resendToken =
                                    resendOtpResponse.data!.token.toString();
                                print("resendToken12 =$resendToken");
                              }
                              if (state.status ==
                                  LiveLikeIronMenStatus.resendOtpError) {
                                setState(() {
                                  isLoading = true;
                                });
                                print("resenderror");
                                print(state.errorData?.message);
                                String message = state.errorData?.message ??
                                    state.error ??
                                    "";
                                showToast(context: context, message: message);
                              }
                            }

                            if (state.status == LiveLikeIronMenStatus.verifyUserSuccess) {
                              VerifyUserResponse verifyUserResponse = state.responseData?.response as VerifyUserResponse;
                              PreferenceManager.insertValue(
                                  key: TOKEN,
                                  value: verifyUserResponse.data?.token.toString());
                              PreferenceManager.insertValue(
                                  key: "email",
                                  value: verifyUserResponse.data?.email.toString());
                              PreferenceManager.insertValue(
                                  key: "firstName",
                                  value: verifyUserResponse.data?.firstName.toString());
                              PreferenceManager.insertValue(
                                  key: "lastname",
                                  value: verifyUserResponse.data?.lastName.toString());
                              PreferenceManager.insertValue(
                                  key: "phone",
                                  value: verifyUserResponse.data?.phone.toString());
                              PreferenceManager.insertValue(
                                  key: "userId",
                                  value: verifyUserResponse.data?.id.toString() ?? '');
                              PreferenceManager.insertValue(
                                  key: "storeUrl",
                                  value: verifyUserResponse.data?.storeUrl.toString() ?? '');
                              showToast(message: verifyUserResponse.message.toString());

                              if (widget.screenFrom == UiHelper.FORGOT) {
                                // showToast(context: context,message: emailVerifyOtpResponse.message.toString());
                                Navigator.pushReplacement(context,
                                    MaterialPageRoute(builder: (BuildContext context) {
                                  return ResetPassword(email: widget.email);
                                }));
                              }

                              if (widget.screenFrom == UiHelper.LOGIN) {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => const LoginPage()),
                                  (Route<dynamic> route) => false,
                                );
                              }

                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const Welcome()),
                                (Route<dynamic> route) => false,
                              );

                              /// Navigator.pushAndRemoveUntil(
                            }
                            if (state.status ==
                                LiveLikeIronMenStatus.verifyUserError) {
                              setState(() {
                                isLoading = false;
                              });
                              print(state.errorData?.message);
                              String message =
                                  state.errorData?.message ?? state.error ?? "";
                              showToast(context: context, message: message);
                            }

                            if (state.status ==
                                LiveLikeIronMenStatus.resendOtpSuccess) {
                              // setState(() {
                              //   isLoading = true;
                              // });
                              print("resendsuccess");
                              ResendOtpResponse resendOtpResponse = state
                                  .responseData?.response as ResendOtpResponse;
                              showToast(
                                  message:
                                      resendOtpResponse.message.toString());
                              resendToken =
                                  resendOtpResponse.data!.token.toString();
                              print("resendToken12 =$resendToken");
                            }
                            if (state.status ==
                                LiveLikeIronMenStatus.resendOtpError) {
                              setState(() {
                                isLoading = false;
                              });
                              print("resenderror");
                              print(state.errorData?.message);
                              String message =
                                  state.errorData?.message ?? state.error ?? "";
                              showToast(context: context, message: message);
                            }

                            if (state.status ==
                                LiveLikeIronMenStatus.resendOtpSuccess1) {
                              // setState(() {
                              //   isLoading = true;
                              // });
                              setState(() {
                                isLoading = true;
                                isResendOtpClicked = true;
                              });
                              print("resendsuccess");
                              ResendOtpResponse resendOtpResponse = state
                                  .responseData?.response as ResendOtpResponse;
                              showToast(
                                  message:
                                      resendOtpResponse.message.toString());
                              resendToken1 =
                                  resendOtpResponse.data!.token.toString();
                              print("resendToken12 =$resendToken");
                            }
                            if (state.status ==
                                LiveLikeIronMenStatus.resendOtpError1) {
                              setState(() {
                                isLoading = false;
                              });
                              print("resenderror");
                              print(state.errorData?.message);
                              String message =
                                  state.errorData?.message ?? state.error ?? "";
                              showToast(context: context, message: message);
                            }
                          },
                          builder: (context, state) {
                            return Column(
                              children: <Widget>[
                                largeText16(context, 'Enter OTP',
                                    textColor: const Color(0xff7D7D7D),
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16),
                                UiHelper.verticalSpace(height: 16),
                                PinCodeTextField(
                                  appContext: context,
                                  length: 4,
                                  obscureText: false,
                                  animationType: AnimationType.fade,
                                  animationDuration:
                                      const Duration(milliseconds: 300),
                                  errorAnimationController:
                                      errorController, // Pass it here
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly
                                  ],
                                  pinTheme: PinTheme(
                                    shape: PinCodeFieldShape.underline,
                                    activeColor: const Color(0xff7D7D7D),
                                    activeFillColor: const Color(0xff7D7D7D),
                                    disabledColor: const Color(0xff7D7D7D),
                                    selectedColor: const Color(0xffFF0135),
                                    //    selectedFillColor: const Color(0xffFF0135),
                                    selectedFillColor: Colors.blue,
                                    inactiveColor: const Color(0xff7D7D7D),
                                    fieldHeight: 50,
                                    fieldWidth: 50,
                                    activeBorderWidth: 1.0,
                                    inactiveBorderWidth: 1.0,
                                  ),
                                  onChanged: (value) {
                                    setState(() {
                                      currentText = value;
                                    });
                                    print('currentText:$currentText');
                                  },
                                ).pOnly(left: 14, right: 14),
                                const SizedBox(height: 8),
                                Align(
                                  alignment: Alignment.centerRight,

                                  child: TextButton(
                                    onPressed: _resendOtp, // Always enabled
                                    child: Text(
                                      "Resend OTP",
                                      style: TextStyle(color: Color(0xff7D7D7D),),
                                    ),
                                  ),

                                ),
                                const SizedBox(height: 25),
                                Center(
                                    child: shadowButton(
                                  context: context,
                                  title: 'Submit',
                                  fontSize: 16,
                                  isLoading: state.status ==
                                          LiveLikeIronMenStatus
                                              .verifyUserLoading ||
                                      state.status ==
                                          LiveLikeIronMenStatus
                                              .emailVerifyLoading,
                                  onTap: () async {
                                    String? deviceToken =
                                        await FirebaseMessaging.instance
                                            .getToken();

                                    print("this is for blocprovider");
                                    if (currentText.isEmpty) {
                                      showToast(
                                          context: context,
                                          message: "Please enter an OTP");
                                    } else if (currentText.length != 4) {
                                      showToast(
                                          context: context,
                                          message:
                                              "OTP should be of four digits");
                                    } else {
                                      if (widget.screenFrom == UiHelper.SIGNUP) {
                                        isInternetConnected().then((value) {
                                          if (value == true) {
                                            String otp = currentText.toString();
                                            print("otp");
                                            print(otp);
                                            print(widget.token);

                                            if (isResendOtpClicked) {
                                              String otp = currentText.toString();
                                              print("otp of resend ");
                                              print(otp);
                                              print(widget.token);
                                              print("resendOtpToken 123 =$resendToken");
                                              // if(isResendOtpClicked && widget.screenFrom == UiHelper.SIGNUP && resendToken1.isNotEmpty){
                                              if (resendToken1.isNotEmpty) {
                                                BlocProvider.of<LiveLikeIronMenCubit>(context).verifyUser(
                                                        otp,
                                                        resendToken1,
                                                        deviceToken.toString()
                                                );
                                              } else {
                                                BlocProvider.of<LiveLikeIronMenCubit>(context).emailVerifyOtp(
                                                  otp,
                                                  resendToken1,
                                                );
                                              }
                                            }
                                            else {
                                              BlocProvider.of<LiveLikeIronMenCubit>(context).verifyUser(
                                                  otp, widget.token,
                                                  deviceToken.toString()
                                              );
                                            }
                                          } else {
                                            showToast(message: notConnected);
                                          }
                                        });
                                      }
                                      if (widget.screenFrom ==
                                          UiHelper.FORGOT) {
                                        isInternetConnected().then((value) {
                                          if (value == true) {
                                            if (isResendOtpClicked) {
                                              String otp = currentText.toString();
                                              print("otp");
                                              print(otp);
                                              print(widget.token);
                                              print("resendOtpToken 123 =$resendToken");
                                              BlocProvider.of<LiveLikeIronMenCubit>(context).emailVerifyOtp(
                                                otp,
                                                resendToken,
                                              );
                                            } else {
                                              String otp = currentText.toString();
                                              print("otp");
                                              print(otp);
                                              print(widget.token);
                                              print("resendOtpToken 123 =$resendToken");
                                              BlocProvider.of<LiveLikeIronMenCubit>(context).emailVerifyOtp(
                                                otp,
                                                widget.token,
                                              );
                                            }
                                          } else {
                                            showToast(message: notConnected);
                                          }
                                        });
                                      }
                                      if (widget.screenFrom == UiHelper.LOGIN) {
                                        isInternetConnected().then((value) {
                                          if (value == true) {
                                            String otp = currentText.toString();
                                            print("otp");
                                            print(otp);
                                            print(widget.token);
                                            BlocProvider.of<LiveLikeIronMenCubit>(context).verifyUser(
                                                otp, widget.token,
                                                    deviceToken.toString()
                                            );
                                          } else {
                                            showToast(message: notConnected);
                                          }
                                        });
                                      }
                                    }
                                  },
                                )),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
