import 'dart:async';
import 'dart:ui';

import 'package:app_links/app_links.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/get_home_screen_banner_response.dart';
import 'package:live_like_iron_man_flutter/provider/notification_screen_provider.dart';
import 'package:live_like_iron_man_flutter/screens/bottom_navbar.dart';
import 'package:live_like_iron_man_flutter/screens/notification/notification.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_appbar.dart';
import 'package:live_like_iron_man_flutter/utils/custom_drawer.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/push_notificaiton_service.dart';
import 'package:live_like_iron_man_flutter/utils/strings.dart';
import 'package:provider/provider.dart';
import '../../utils/shared_preference.dart';

import '../devotional/post_screen.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  String firstName = "";
  String profileImageUrl = "";
  String bannerImageUrl = "";

  List<dynamic> banners = []; // To store banner data


  late AppLinks _appLinks;
  String _deepLink = 'No deep link received';

  @override
  void initState() {
    String tone = PreferenceManager.getStringValue(key: "token").toString() ?? '';
    getStoredValue();
    print("token in welcome");
    print(tone);
    // _initDeepLinkListener();
    initAppLinks();
    super.initState();

////new code
    ///gives you message on which user taps
    ///and it opened the from terminated state
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) {
        print("message 2 ${message.toMap()}");
        debugPrint("message 2 ${message.data}");
        print("message data 1=${message.data['type']}");
        // final routeFromMessage = message.data["route"];

        print("getInitialMessage called");
        debugPrint("getInitialMessage called");

        // _moveToRespectiveScreenAccToNotificationNew(message);
        // if (navigatorKey.currentContext != null) {
        final notificationScreenProvider =
            Provider.of<NotificationScreenProvider>(
                navigatorKey.currentContext!,
                listen: false);
        notificationScreenProvider.setNotificationStatus(true);
        // }

        if (AppConstants.isUserLoggedIn()) {
          Navigator.of(context).push(MaterialPageRoute(builder: (context) {
            return const NotificationPage();
          }));
        }
      }
    });

    /////
    _getBannerImage();
  }

  Future<void> initAppLinks() async {
    _appLinks = AppLinks();

    // Listen for deep links while the app is running
    _appLinks.uriLinkStream.listen((Uri? uri) {
      if (uri != null) {
        print('Received deep link: $uri');
        setState(() {
          _deepLink = uri.toString();
        });

        if (_deepLink != null && _deepLink.isNotEmpty) {
          if (_deepLink == 'https://livelikeiron.org/api/redirect-to-app') {
          } else {
            String baseUrl = _deepLink.contains('?')
                ? _deepLink.substring(0, _deepLink.indexOf('?'))
                : _deepLink;

            int lastSlashIndex = baseUrl.lastIndexOf("/");

            // Extract the part after the last slash
            String sharedPostTimeStamp = baseUrl.substring(lastSlashIndex + 1);

            print("deep link result = $sharedPostTimeStamp");
            Future.delayed(const Duration(seconds: 1)).then((_) {
              print("delay completed");
              if (sharedPostTimeStamp != null &&
                  sharedPostTimeStamp.isNotEmpty) {
                print("inside navigation");
                print("timestamp from link =$sharedPostTimeStamp");
                Navigator.push(
                    navigatorKey.currentContext!,
                    MaterialPageRoute(
                        builder: (_) => PostScreen(
                              sharedPostDateTimestamp: sharedPostTimeStamp,
                              isDateTimeFromLink: true,
                            )
                    )
                );
              } else {}
            });
          }
        }
      }
    });

    // Handle the initial deep link when the app is launched
    try {
      final initialLink = await _appLinks.getInitialLink();
      if (initialLink != null) {
        print('App launched with deep link: $initialLink');
        setState(() {
          _deepLink = initialLink.toString();
        });
      } else {
        print('App cannot  launched with deep link: $initialLink');
      }
    } catch (e) {
      print('Error getting initial deep link: $e');
    }
  }

  Future<void> getStoredValue() async {
    firstName = PreferenceManager.getStringValue(key: "firstName") ?? '';
    profileImageUrl = PreferenceManager.getStringValue(key: 'profileImageUrl') ?? "";
    setState(() {}); // Update the state
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arguments = ModalRoute.of(context)?.settings.arguments;
    getStoredValue(); // Refresh the data
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    // double height = appBar.preferredSize.height;
    final statusBarHeight = View.of(context).viewPadding.top;

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        // logic
        SystemNavigator.pop();
      },
      child: Scaffold(
        backgroundColor: AppColors.bgColor,
        appBar: CustomAppBar(
            title: 'Welcome $firstName!',
            titleCenter: false,
            notificationWidget: MyInkWell(
              onTap: () async {
                // Handle the notification icon tap here
                Navigator.push(context,
                    MaterialPageRoute(builder: (BuildContext context) {
                  return const NotificationPage();
                }));
              },
              child: Consumer<NotificationScreenProvider>(
                builder: (context, value, child) {
                  return value.notificationStatus
                      ? Stack(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 19),
                              child: Image.asset(
                                "assets/images/notification.png",
                                height: 18,
                                width: 17,
                              ),
                            ),
                            Positioned(
                              right: 14,
                              top: 0,
                              child: Container(
                                width: 12,
                                height: 12,
                                decoration: const BoxDecoration(
                                    color: Colors.deepOrange,
                                    shape: BoxShape.circle),
                              ),
                            )
                          ],
                        )
                      : Stack(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 19),
                              child: Image.asset(
                                "assets/images/notification.png",
                                height: 18,
                                width: 17,
                              ),
                            ),
                          ],
                        );
                  },
              ),
            )),
        drawer: const CustomDrawer(),
        body: RefreshIndicator(
          onRefresh: _onRefresh,
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            child: Container(
              // height: MediaQuery.of(context).size.height-80-statusBarHeight,
              height: MediaQuery.of(context).size.height - 80,

              ///-statusBarHeight
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                      flex: 9,
                      child: BlocConsumer<LiveLikeIronMenCubit,
                          LiveLikeIronMenState>(
                        listener: (context, state) {
                          if (state.status ==
                              LiveLikeIronMenStatus
                                  .getHomeScreenBannerSuccess) {
                            GetHomeScreenBannerResponse
                                getHomeScreenBannerResponse = state.responseData
                                    ?.response as GetHomeScreenBannerResponse;
                            banners = getHomeScreenBannerResponse.data?.banners
                                ?.map((banner) => banner.bannerUrl ?? "")
                                .toList() ?? [];

                            if (getHomeScreenBannerResponse != null &&
                                getHomeScreenBannerResponse.data != null &&
                                getHomeScreenBannerResponse.data!.bannerUrl != null) {
                              bannerImageUrl = getHomeScreenBannerResponse
                                  .data!.bannerUrl
                                  .toString();
                              setState(() {});
                            }
                          }

                          if (state.status ==
                              LiveLikeIronMenStatus.getHomeScreenBannerError) {
                            String message =
                                state.errorData?.message ?? state.error ?? "";
                            showToast(context: context, message: message);

                            if (message.toLowerCase() ==
                                AppConstants.yourAccountIsInactivated
                                    .toLowerCase()) {
                              AppConstants.moveToLoginScreen(context);
                            }
                          }
                        },
                        builder: (context, state) {
                          // return Image.asset("assets/images/welcome_back.png",width: double.infinity, fit: BoxFit.cover,);

                          return CachedNetworkImage(
                            imageUrl: bannerImageUrl,
                            imageBuilder: (context, imageProvider) => Container(
                              // height: 150,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: imageProvider,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            placeholder: (context, url) => Stack(
                              children: [
                                Image.asset(
                                  "assets/images/welcome_back.png",
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                                Center(
                                  child: const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator()),
                                ),
                              ],
                            ),
                            errorWidget: (context, url, error) => Image.asset(
                              "assets/images/welcome_back.png",
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          );
                        },
                      )
                  ),
              Expanded(
              flex: 8,
              child: GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.2,
                ),
                itemCount: banners.length,
                shrinkWrap: true,
                itemBuilder: (BuildContext context, int index) {
                  return CachedNetworkImage(
                    imageUrl: banners[index], // Now it's a string (URL)
                    imageBuilder: (context, imageProvider) => GestureDetector(
                      onTap: () {
                        int navIndex;
                        if (index == 1) {
                          navIndex = 2;
                        } else if (index == 2) {
                          navIndex = 1;
                        } else {
                          navIndex = index; // Keep other indexes unchanged
                        }
                        print("Tapped Image Index: $index"); // Print index in console
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => BottomNavBar(initialIndex: navIndex),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: imageProvider,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    placeholder: (context, url) => const Center(
                      child: SizedBox(

                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(),
                      ),
                    ),
                    errorWidget: (context, url, error) => Image.asset(
                      "assets/images/daily_kiskstart.png", // Fallback image
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  );
                },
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

  Future<void> _getBannerImage() async {
    AppConstants.isInternetConnected().then((value) async {
      if (value) {
        await BlocProvider.of<LiveLikeIronMenCubit>(context)
            .getHomeScreenBanner();
      } else {
        showToast(message: Strings.noInternetConnection);
      }
    });
  }

  Future<void> _onRefresh() async {
    await _getBannerImage();
  }
}

///test