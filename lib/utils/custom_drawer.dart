import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_overlay_loader/flutter_overlay_loader.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/delete_account_response.dart';
import 'package:live_like_iron_man_flutter/model/get_support_url_response.dart';
import 'package:live_like_iron_man_flutter/screens/auth/login_page.dart';
import 'package:live_like_iron_man_flutter/screens/profile/about_us.dart';
import 'package:live_like_iron_man_flutter/screens/profile/bookmark.dart';
import 'package:live_like_iron_man_flutter/screens/profile/change_password.dart';
import 'package:live_like_iron_man_flutter/screens/prayer_request/my_prayer_request.dart';
import 'package:live_like_iron_man_flutter/screens/profile/edit_profile.dart';
import 'package:live_like_iron_man_flutter/screens/profile/profile.dart';
import 'package:live_like_iron_man_flutter/screens/profile/submit_devotional.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/shared_preference.dart';
import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:velocity_x/velocity_x.dart';
class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  String firstName = "";
  String profileImageUrl ="";
  @override
  void initState() {
    getStoredValue();
    super.initState();
  }
  Future<void> getStoredValue() async {
    firstName = PreferenceManager.getStringValue(key: "firstName") ?? '';
    profileImageUrl = PreferenceManager.getStringValue(key: 'profileImageUrl') ?? "";
  }
  @override
  Widget build(BuildContext context) {
    void pushLoginPage(BuildContext context) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const LoginPage()),
            (Route<dynamic> route) => false,
      );
    }

    return  Container(
      decoration: const BoxDecoration(
        color: Color(0xff333333),
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(60.0),
          //   bottomRight: Radius.circular(69.0),
        ),
        /* boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.3),
            spreadRadius: 1,
            blurRadius: 1,
            offset: const Offset(-10, -15),
          ),
        ],*/
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(60.0),
          bottomRight: Radius.circular(69.0),
        ),
        child: Drawer(
          backgroundColor: const Color(0xff333333),
          child: ListView(
            children: <Widget>[
              Row(
                children: [
                  ClipOval(child: cachedImageWidget(image: profileImageUrl??'',width: 65, height: 65)),
                  UiHelper.horizontalSpace(width: 18),
                  Flexible(child: largeText16(context, firstName,maxLines:2,overflow:TextOverflow.ellipsis,fontSize: 20,fontWeight: FontWeight.w400)),
                ],
              ).pOnly(top:50,left: 16,right: 16),
              const DottedLine(
                direction: Axis.horizontal,
                alignment: WrapAlignment.center,
                lineLength: double.infinity,
                lineThickness: 0.3,
                dashLength: 3.0,
                dashColor: AppColors.whiteColor,
                dashRadius: 0.0,
                dashGapLength: 1.2,
                dashGapColor: Colors.transparent,
                dashGapRadius: 2.0,
              ).pOnly(top:16,bottom: 16),
              CustomDrawerItem(icon: 'assets/images/editProfile.png', label: 'Edit Profile',
                onTap: () async {
                  // _closeSideMenu();
                  // Navigator.of(context).pop();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const EditProfile(),
                      settings: RouteSettings(arguments: 'editProfile'),
                    ),
                  ).then((result) {
                    if (result == 'modified') {
                      getStoredValue(); // Refresh data if modified
                    }
                  });
                },
              ),

              BlocConsumer<LiveLikeIronMenCubit,LiveLikeIronMenState>(builder: (context,state){
                return   CustomDrawerItem(icon: 'assets/images/cart_icon.png', label: 'Store',
                  onTap: (){
                //    Navigator.of(context).pop();
                    //   BlocProvider.of(context)
                    BlocProvider.of<LiveLikeIronMenCubit>(context).getSupportURL();

                  },
                );
              }, listener: (context,state){
                print("state.dfs:$state");
                if(state.status == LiveLikeIronMenStatus.getSupportURLSuccess){
                  GetSupportUrlResponse getSupportUrlResponse = state.responseData?.response as GetSupportUrlResponse;
                  if(getSupportUrlResponse.data!=null && getSupportUrlResponse.data!.isNotEmpty){
                 //     String storeUrl = PreferenceManager.getStringValue(key: "storeUrl") ?? '';
                    String storeUrl = getSupportUrlResponse.data!.first.storeUrl.toString();
                    print("storeUrl123 = $storeUrl");
                      if(storeUrl.isNotEmpty){
                        print("storeUrl = $storeUrl");
                        // Uri uri = Uri.parse(addHttpIfNeeded(storeUrl ?? ''));
                        Uri uri = Uri.parse(addHttpIfNeeded(storeUrl ?? ''));
                        String scheme = uri
                            .scheme; // Extract the scheme
                        String host = uri.host;
                        String path = uri.path;
                        final Uri toLaunch = Uri(
                            scheme: scheme,
                            host: host,
                            path: path);
                        //       _launched = _launchInAppWithBrowserOptions(toLaunch);
                        _launchInAppWithBrowserOptions(
                            toLaunch);
                      }
                  }
                }
                if(state.status == LiveLikeIronMenStatus.getSupportURLError){
                  print(state.errorData?.message);
                  String message = state.errorData?.message ?? state.error ?? "";
                  showToast(context: context, message: message);
                  if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
                    AppConstants.moveToLoginScreen(context);
                  }

                }
              }),
              CustomDrawerItem(icon: 'assets/images/submitDevotionals.png', label: 'Submit Devotionals',
                onTap: (){
                  // Navigator.of(context).pop();
                  _closeSideMenu();
                  pushScreen(context, withNavBar: false,
                    screen: const SubmitDevotional(),
                    pageTransitionAnimation: PageTransitionAnimation.cupertino,
                  );
                },
              ),
              CustomDrawerItem(icon: 'assets/images/myPrayer.png', label: 'My Prayer Request',
                onTap: (){
                  // Navigator.of(context).pop();
                  // _closeSideMenu();
                  pushScreen(context, withNavBar: false,
                    screen: const MyPrayerRequest(),
                    pageTransitionAnimation: PageTransitionAnimation.cupertino,
                  );
                },
              ),
              CustomDrawerItem(icon: 'assets/images/bookmark.png', label: 'Bookmark',
                onTap: (){
                  // Navigator.of(context).pop();
                  _closeSideMenu();
                  pushScreen(context, withNavBar: false,
                    screen: const BookMark(),
                    pageTransitionAnimation: PageTransitionAnimation.cupertino,
                  );
                },
              ),
              CustomDrawerItem(icon: 'assets/images/changePassword.png', label: 'Change Password',
                onTap: (){
                  // Navigator.of(context).pop();
                  _closeSideMenu();
                  pushScreen(context, withNavBar: false,
                    screen: const ChangePassword(),
                    pageTransitionAnimation: PageTransitionAnimation.cupertino,
                  );
                },
              ),
              CustomDrawerItem(icon: 'assets/images/contact_us_icon.png', label: 'Report Technical Issue',
                onTap: (){
                  _closeSideMenu();
                  launchEmail();
                  // Navigator.of(context).pop();
                  // pushScreen(context, withNavBar: false,
                  //   screen: const AboutUs(screenFrom: AppConstants.privacyPolicy,),
                  //   pageTransitionAnimation: PageTransitionAnimation.cupertino,
                  // );
                },
              ),
              CustomDrawerItem(icon: 'assets/images/aboutUs.png', label: 'About Us',
                onTap: (){
                  // Navigator.of(context).pop();
                  _closeSideMenu();
                  pushScreen(context, withNavBar: false,
                    screen: const AboutUs(screenFrom: AppConstants.aboutUs,),
                    pageTransitionAnimation: PageTransitionAnimation.cupertino,
                  );
                },
              ),
              CustomDrawerItem(icon: 'assets/images/privacyPolicy.png', label: 'Privacy Policy',
                onTap: (){
                  // Navigator.of(context).pop();
                  _closeSideMenu();
                  pushScreen(context, withNavBar: false,
                    screen: const AboutUs(screenFrom: AppConstants.privacyPolicy,),
                    pageTransitionAnimation: PageTransitionAnimation.cupertino,
                  );
                },
              ),

              CustomDrawerItem(icon: 'assets/images/termsAndCond.png', label: 'Terms & Conditions',
                onTap: (){
                  // Navigator.of(context).pop();
                  _closeSideMenu();
                  pushScreen(context, withNavBar: false,
                    screen:  const AboutUs(screenFrom: AppConstants.termsAndCondition,),
                    pageTransitionAnimation: PageTransitionAnimation.cupertino,
                  );
                },
              ),
              CustomDrawerItem(icon: 'assets/images/logout.png', label: 'Logout',
                onTap: (){
                  showDialog(
                      context: context,
                      builder: (context) => StatefulBuilder(
                          builder: (context,stateSetter){
                            return BlocConsumer<LiveLikeIronMenCubit,LiveLikeIronMenState>(listener: (context,state){
                              // if(state.status == LiveLikeIronMenStatus.deleteAccountSuccess){
                              //
                              // }
                              //
                              // if(state.status == LiveLikeIronMenStatus.deleteAccountError){
                              //
                              // }
                              if (state.status == LiveLikeIronMenStatus.deleteAccountSuccess) {
                                print("loginsuccess");
                                DeleteAccountResponse deleteAccountResponse =
                                state.responseData?.response as DeleteAccountResponse;

                                // showToast(
                                //     context: context,
                                //     message: deleteAccountResponse.message ?? "");
                              }

                              if (state.status == LiveLikeIronMenStatus.deleteAccountError) {
                                print(state.errorData?.message);
                                String message = state.errorData?.message ?? state.error ?? "";
                                // showToast(context: context, message: message);
                              }///
                            },builder: (context,state){
                              return AlertDialog(
                                elevation: 0,
                                backgroundColor: Colors.transparent,
                                contentPadding: EdgeInsets.zero,
                                insetPadding: const EdgeInsets.symmetric(horizontal: 0),
                                content: Container(
                                  height: 197,
                                  width: 349,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.white,
                                  ),
                                  child: Column(
                                    children: [
                                      const SizedBox(height: 45,),
                                      commonText(data: "Are you sure you want to logout?", fontSize: 16, fontWeight: FontWeight.w500, fontFamily: "Roboto", color: Colors.black,),
                                      const SizedBox(height: 30,),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          gradientButton(
                                              // isLoading: state.status == LiveLikeIronMenStatus.deleteAccountLoading,
                                              context: context, height: 48, width: 100, labelText: 'Yes',borderRadiusValue:5,
                                              customGradient:  LinearGradient(colors: [  const Color(0xFF333333), const Color(0xFF333333).withOpacity(0.3),],),
                                              onTap: (){
                                                // BlocProvider.of<LiveLikeIronMenCubit>(context).deleteAccount().whenComplete((){
                                                //   Navigator.of(context).pop();
                                                //   // UiHelper.toastMessage('Logout successfully');
                                                //   Loader.hide();
                                                //   PreferenceManager.clearPreferences();
                                                //   pushLoginPage(context);
                                                // });
                                                BlocProvider.of<LiveLikeIronMenCubit>(context).logout();
                                                Navigator.of(context).pop();
                                                PreferenceManager.clearPreferences();
                                                pushLoginPage(context);
                                              }
                                          ),
                                          const SizedBox(width: 20,),
                                          gradientButton(context: context, height: 48, width: 100, labelText: 'No',borderRadiusValue:5,
                                              customGradient:  LinearGradient(colors: [  const Color(0xFF333333), const Color(0xFF333333).withOpacity(0.3),],),
                                              onTap: (){
                                                Navigator.of(context).pop();
                                              }
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );

                            });
                          })
                  );
                },
              ),
              CustomDrawerItem(icon: 'assets/images/delete.png', label: 'Delete Account',
                  onTap: (){
                    showDialog(
                        context: context,
                        builder: (context) => StatefulBuilder(
                            builder: (context,stateSetter){
                              return BlocConsumer<LiveLikeIronMenCubit,LiveLikeIronMenState>(
                              listener: (context,state){
                                if (state.status == LiveLikeIronMenStatus.deleteAccountSuccess) {
                                  print("loginsuccess");
                                  DeleteAccountResponse deleteAccountResponse =
                                  state.responseData?.response as DeleteAccountResponse;

                                  showToast(
                                      context: context,
                                      message: deleteAccountResponse.message ?? "");
                                }

                                if (state.status == LiveLikeIronMenStatus.deleteAccountError) {
                                  print(state.errorData?.message);
                                  String message = state.errorData?.message ?? state.error ?? "";
                                  showToast(context: context, message: message);
                                }///
                              }, builder: (context,state){
                                return AlertDialog(
                                  elevation: 0,
                                  contentPadding: EdgeInsets.zero,
                                  backgroundColor: Colors.transparent,
                                  insetPadding: EdgeInsets.symmetric(horizontal: 0),
                                  content: Container(
                                    height: 197,
                                    width: 349,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.white,
                                    ),
                                    child: Column(
                                      children: [
                                        const SizedBox(
                                          height: 35,
                                        ),
                                        commonText(data: "Are you sure you want to delete your", fontSize: 16, fontWeight: FontWeight.w500, fontFamily: "Roboto", color: Colors.black,),
                                        Center(child: commonText(data: "account?", fontSize: 16, fontWeight: FontWeight.w500, fontFamily: "Roboto", color: Colors.black,)),
                                        const SizedBox(
                                          height: 25,
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            gradientButton(
                                                isLoading:  state.status == LiveLikeIronMenStatus.deleteAccountLoading,
                                                context: context, height: 48, width: 100, labelText: 'Yes',borderRadiusValue:5,
                                                customGradient:  LinearGradient(colors: [  const Color(0xFF333333), const Color(0xFF333333).withOpacity(0.3),],),
                                                onTap: (){
                                                  BlocProvider.of<LiveLikeIronMenCubit>(context).deleteAccount().whenComplete((){
                                                    Navigator.of(context).pop();
                                                    Loader.hide();
                                                    PreferenceManager.clearPreferences();
                                                    pushLoginPage(context);
                                                  });
                                                }
                                            ),
                                            const SizedBox(width: 20,),
                                            gradientButton(context: context, height: 48, width: 100, labelText: 'No',borderRadiusValue:5,
                                                customGradient:  LinearGradient(colors: [  const Color(0xFF333333), const Color(0xFF333333).withOpacity(0.3),],),
                                                onTap: (){
                                                  Navigator.of(context).pop();
                                                }
                                            ),
                                          ],
                                        ),

                                      ],
                                    ),
                                  ),
                                );
                              });
                            })
                    );
                  },
                  showDivider:false).pOnly(bottom: 12),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _launchInAppWithBrowserOptions(Uri url) async {
    if (!await launchUrl(
      url,
      mode: LaunchMode.inAppBrowserView,
      browserConfiguration: const BrowserConfiguration(/*showTitle: true*/),
    )) {
      throw Exception('Could not launch $url');
    }
  }

   launchEmail() async{
    String email = Uri.encodeComponent("support@livelikeiron.org");
    String subject = Uri.encodeComponent("");
    String body = Uri.encodeComponent("");
    print(subject); //output: Hello%20Flutter
    Uri mail = Uri.parse("mailto:$email?subject=$subject&body=$body");
    try {
      if (await launchUrl(mail)) {
    //email app opened
    } else {
    //email app is not opened
     }
    } catch (e) {
    rethrow;
    }
  }

  void _closeSideMenu() {
    // Navigator.of(context).pop();
  }
}



class CustomDrawerItem extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback? onTap;
  final bool? showDivider;

  const CustomDrawerItem({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return   Column(
      children: [
        MyInkWell(
          onTap: () async {
            if (onTap != null) onTap!();
          },
          child: Row(
            children: [
              Image.asset(icon, width: 40, height: 40),
              UiHelper.horizontalSpace(width: 18),
              largeText16(context, label,fontSize: 16,fontWeight: FontWeight.w500),
            ],
          ).pOnly(left: 16,right: 16,bottom: 16),
        ),
        showDivider==true?const DottedLine(
          direction: Axis.horizontal,
          alignment: WrapAlignment.center,
          lineLength: double.infinity,
          lineThickness: 0.3,
          dashLength: 3.0,
          dashColor: AppColors.whiteColor,
          dashRadius: 0.0,
          dashGapLength: 1.0,
          dashGapColor: Colors.transparent,
          dashGapRadius: 2.0,
        ).pOnly(bottom: 14):const SizedBox(),
      ],
    );
    /* return ListTile(
      leading: Image.asset(icon, width: 24, height: 24, color: Colors.white),
      title: Text(text, style: TextStyle(color: Colors.white)),
      onTap: () {
        // Handle drawer item tap
      },
      horizontalTitleGap: 16.0,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.0),
      dense: true,
      tileColor: Color(0xff333333),
      visualDensity: VisualDensity.compact,
    );*/
  }
}