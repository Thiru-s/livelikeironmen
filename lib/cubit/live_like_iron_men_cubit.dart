
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:live_like_iron_man_flutter/model/post_data/add_devotional_content_data.dart';
import 'package:live_like_iron_man_flutter/repository/livelikeironmen_repository.dart';
import 'package:live_like_iron_man_flutter/repository/response_status.dart';
import 'package:badges/badges.dart';
part 'live_like_iron_men_state.dart';


///testing

class LiveLikeIronMenCubit extends Cubit<LiveLikeIronMenState> {
  final LiveLikeIronMenRepository repository;


  LiveLikeIronMenCubit(this.repository) : super(const LiveLikeIronMenState());

  Future<void> logInCall(Map<String,dynamic> loginDetails, String token) async{
    emit(state.copyWith(status: LiveLikeIronMenStatus.loginLoading));
    try{
      ResponseData responseData = await repository.logIn(loginDetails, token);
      emit(state.copyWith(status: LiveLikeIronMenStatus.loginSuccess,responseData: responseData));
    }
     on ErrorData catch (errorData){
       emit(state.copyWith(status: LiveLikeIronMenStatus.loginError,errorData: errorData,error: null));
     }
     catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.loginError,error: e.toString(),errorData: null));
     }

  }

  Future<void> signUp(Map<String,dynamic> signUpDetails,String token) async{
    emit(state.copyWith(status: LiveLikeIronMenStatus.signUpLoading));
    try{
      ResponseData responseData = await repository.signUp(signUpDetails, token);
      emit(state.copyWith(status: LiveLikeIronMenStatus.signUpSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      emit(state.copyWith(status: LiveLikeIronMenStatus.signUpError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.signUpError,error: e.toString(),errorData: null));
    }
  }

  Future<void> verifyUser(String otp,String token,
      String deviceToken
      ) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.verifyUserLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.verifyUser(otp,token, deviceToken);
      emit(state.copyWith(status: LiveLikeIronMenStatus.verifyUserSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.verifyUserError,errorData: errorData, error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.verifyUserError,error: e.toString(),errorData: null));
    }
  }

  Future<void> forgotPassword(String email) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.forgotPasswordLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.forgotPassword(email);
      emit(state.copyWith(status: LiveLikeIronMenStatus.forgotPasswordSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.forgotPasswordError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.forgotPasswordError, error: e.toString(),errorData: null));
    }
  }

  Future<void> emailVerifyOtp(String otp,String token) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.emailVerifyLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.emailVerifyOtp(otp,token);
      emit(state.copyWith(status: LiveLikeIronMenStatus.emailVerifySuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.emailVerifyError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.emailVerifyError, error: e.toString(),errorData: null));
    }
  }

  Future<void> resetPassword(Map<String,dynamic> resetDetails) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.resetPasswordLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.resetPassword(resetDetails);
      emit(state.copyWith(status: LiveLikeIronMenStatus.resetPasswordSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.resetPasswordError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.resetPasswordError, error: e.toString(),errorData: null));
    }
  }

  Future<void> changePassword(Map<String,dynamic> changePasswordDetails, String token) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.changePasswordLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.changePassword(changePasswordDetails,token);
      emit(state.copyWith(status: LiveLikeIronMenStatus.changePasswordSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.changePasswordError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.changePasswordError, error: e.toString(),errorData: null));
    }
  }

  Future<void> resendOtp(String email,{required String resendOtpToken}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.resendOtpLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.resendOtp(email,resendOtpToken: resendOtpToken);
      print("Response Data: ${responseData.response}");
      emit(state.copyWith(status: LiveLikeIronMenStatus.resendOtpSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.resendOtpError,errorData: errorData,error: null));
    }
    catch(e){
      print("Dio Error: $e");

      emit(state.copyWith(status: LiveLikeIronMenStatus.resendOtpError, error: e.toString(),errorData: null));
    }
  }

  ///for signup resend otp2
  Future<void> resendOtp2(String email,{required String resendOtpToken}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.resendOtpLoading1));
    try{
      print("trycubit");
      ResponseData responseData = await repository.resendOtp2(email,resendOtpToken: resendOtpToken);
      emit(state.copyWith(status: LiveLikeIronMenStatus.resendOtpSuccess1,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.resendOtpError1,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.resendOtpError1, error: e.toString(),errorData: null));
    }
  }

  Future<void> getProfile() async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getProfileLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getProfile();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getProfileSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getProfileError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getProfileError, error: e.toString(),errorData: null));
    }
  }

  Future<void> getProfile1() async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getProfileLoading1));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getProfile();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getProfileSuccess1,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getProfileError1,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getProfileError1, error: e.toString(),errorData: null));
    }
  }

  Future<void> updateProfileCall({required String firstName,required lastName,required String phone,
    required countryCode,required String countryIsoCode,File? image}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.updateProfileLoading));
    try{
      ResponseData responseData = await repository.updateProfile( firstName:
          firstName, lastName:lastName, phone:phone,countryCode: countryCode,countryDescription: countryIsoCode,image: image);
      // ResponseData responseData = await repository.updateProfile( firstName, lastName, phone,image: image);
      emit(state.copyWith(status: LiveLikeIronMenStatus.updateProfileSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      emit(state.copyWith(status: LiveLikeIronMenStatus.updateProfileError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.updateProfileError, error: e.toString(),errorData: null));
    }
  }

  Future<void> getAllPrayerRequest() async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getAllPrayersLoading));
    try {
      print("trycubit");
      ResponseData responseData = await repository.getAllPrayerRequest();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllPrayersSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllPrayersError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllPrayersError, error: e.toString(),errorData: null));
    }
  }

  Future<void> getAllPrayerRequest1() async {
  //  emit(state.copyWith(status: LiveLikeIronMenStatus.getAllPrayersLoading));
    try {
      print("trycubit");
      ResponseData responseData = await repository.getAllPrayerRequest();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllPrayersSuccess1,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllPrayersError1,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllPrayersError1, error: e.toString(),errorData: null));
    }
  }

  Future<void> getAllMyPrayerRequest() async {
     emit(state.copyWith(status: LiveLikeIronMenStatus.getAllMyPrayersLoading));
    try {
      print("trycubit");
      ResponseData responseData = await repository.getAllMyPrayerRequest();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllMyPrayersSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllMyPrayersError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllMyPrayersError, error: e.toString(),errorData: null));
    }
  }

  Future<void> getAllMyPrayerRequest1() async {
    //  emit(state.copyWith(status: LiveLikeIronMenStatus.getAllPrayersLoading));
    try {
      print("trycubit");
      ResponseData responseData = await repository.getAllMyPrayerRequest();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllMyPrayersSuccess1,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllMyPrayersError1,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllMyPrayersError1, error: e.toString(),errorData: null));
    }
  }

  Future<void> addPrayerRequest(Map<String,dynamic> addPrayerDetails) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.addPrayerRequestLoading));
    try {
      ResponseData responseData = await repository.addPrayerRequest(addPrayerDetails);
      emit(state.copyWith(status: LiveLikeIronMenStatus.addPrayerRequestSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      emit(state.copyWith(status: LiveLikeIronMenStatus.addPrayerRequestError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.addPrayerRequestError, error: e.toString(),errorData: null));
    }
  }

  Future<void> hitPrayerCall(String postId, bool isPrayed) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.hitPrayerLoading));
    try {
      ResponseData responseData = await repository.hitPrayer(postId, isPrayed);
      emit(state.copyWith(status: LiveLikeIronMenStatus.hitPrayerSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      emit(state.copyWith(status: LiveLikeIronMenStatus.hitPrayerError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.hitPrayerError, error: e.toString(),errorData: null));
    }
  }

  Future<void> hitPrayerCall1(String postId, bool isPrayed) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.hitPrayerLoading1));
    try {
      ResponseData responseData = await repository.hitPrayer(postId, isPrayed);
      emit(state.copyWith(status: LiveLikeIronMenStatus.hitPrayerSuccess1,responseData: responseData));
    }
    on ErrorData catch (errorData){
      emit(state.copyWith(status: LiveLikeIronMenStatus.hitPrayerError1,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.hitPrayerError1, error: e.toString(),errorData: null));
    }
  }

  Future<void> hitPrayerCall2(String postId, bool isPrayed) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.hitPrayerLoading2));
    try {
      ResponseData responseData = await repository.hitPrayer(postId, isPrayed);
      emit(state.copyWith(status: LiveLikeIronMenStatus.hitPrayerSuccess2,responseData: responseData));
    }
    on ErrorData catch (errorData){
      emit(state.copyWith(status: LiveLikeIronMenStatus.hitPrayerError2,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.hitPrayerError2, error: e.toString(),errorData: null));
    }
  }

  Future<void> reportPrayerCall({required Map<String,dynamic> reportData}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.reportPrayerLoading));
    try {
      ResponseData responseData = await repository.reportPrayer(reportData:reportData);
      emit(state.copyWith(status: LiveLikeIronMenStatus.reportPrayerSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      emit(state.copyWith(status: LiveLikeIronMenStatus.reportPrayerError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.reportPrayerError, error: e.toString(),errorData: null));
    }
  }


  Future<void> addDevotionalContent(AddDevotionalContentData addDevotionalContentData) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.addDevotionalLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.addDevotionContentApi(addDevotionalContentData);
      emit(state.copyWith(status: LiveLikeIronMenStatus.addDevotionalSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.addDevotionalError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.addDevotionalError, error: e.toString(),errorData: null));
    }
  }

  Future<void> getDailyDevotional({String date =""}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getDailyDevotionalLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getDailyDevotionalList(date: date);
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDailyDevotionalSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDailyDevotionalError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDailyDevotionalError, error: e.toString(),errorData: null));
    }
  }

  Future<void> getBookMarkLatest({String date =""}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getDailyDevotionalLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getDailyDevotionalList(date: date);
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDailyDevotionalSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDailyDevotionalError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDailyDevotionalError, error: e.toString(),errorData: null));
    }
  }

  Future<void> getDailyDevotional1({String date =""}) async {
  //  emit(state.copyWith(status: LiveLikeIronMenStatus.getDailyDevotionalLoading1));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getDailyDevotionalList(date: date);
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDailyDevotionalSuccess1,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDailyDevotionalError1,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDailyDevotionalError1, error: e.toString(),errorData: null));
    }
  }


  Future<void> hitLikeOrUnlike(Map<String, dynamic> hitLikeData) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.hitLikeLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.hitLikeOrUnlikeApi(hitLikeData);
      emit(state.copyWith(status: LiveLikeIronMenStatus.hitLikeSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.hitLikeError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.hitLikeError, error: e.toString(),errorData: null));
    }
  }

  Future<void> hitLikeOrUnlike1(Map<String, dynamic> hitLikeData) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.hitLikeLoading1));
    try{
      print("trycubit");
      ResponseData responseData = await repository.hitLikeOrUnlikeApi(hitLikeData);
      emit(state.copyWith(status: LiveLikeIronMenStatus.hitLikeSuccess1,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.hitLikeError1,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.hitLikeError1, error: e.toString(),errorData: null));
    }
  }

  // Future<void> hitLikeOrUnlikeBookmark(Map<String, dynamic> hitLikeData) async {
  //   emit(state.copyWith(status: LiveLikeIronMenStatus.hitLikeBookmarkLoading));
  //   try{
  //     print("trycubit");
  //     ResponseData responseData = await repository.hitLikeOrUnlikeApi(hitLikeData);
  //     emit(state.copyWith(status: LiveLikeIronMenStatus.hitLikeBookmarkSuccess,responseData: responseData));
  //   }
  //   on ErrorData catch (errorData){
  //     print("errordatacubit");
  //     emit(state.copyWith(status: LiveLikeIronMenStatus.hitLikeBookmarkError,errorData: errorData,error: null));
  //   }
  //   catch(e){
  //     emit(state.copyWith(status: LiveLikeIronMenStatus.hitLikeBookmarkError, error: e.toString(),errorData: null));
  //   }
  // }

  Future<void> postComment(Map<String, dynamic> addCommentData) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.addCommentLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.addCommentApi(addCommentData);
      emit(state.copyWith(status: LiveLikeIronMenStatus.addCommentSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.addCommentError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.addCommentError, error: e.toString(),errorData: null));
    }
  }

  Future<void> getAllComments({required String postId}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getAllCommentsLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getAllCommentsApi(postId: postId);
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllCommentsSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllCommentsError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllCommentsError, error: e.toString(),errorData: null));
    }
  }

  Future<void> getDevotionalBookmark() async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getDevotionalBookMarkLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getDevotionalBookmarkApi();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDevotionalBookMarkSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDevotionalBookMarkError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDevotionalBookMarkError, error: e.toString(),errorData: null));
    }
  }

  Future<void> getDevotionalBookmark1() async {
    // emit(state.copyWith(status: LiveLikeIronMenStatus.getDevotionalBookMarkLoading1));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getDevotionalBookmarkApi();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDevotionalBookMarkSuccess1,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDevotionalBookMarkError1,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDevotionalBookMarkError1, error: e.toString(),errorData: null));
    }
  }

  Future<void> getAllPrayerBookmark() async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getPrayerBookMarkLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getPrayerBookmarkApi();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getPrayerBookMarkSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getPrayerBookMarkError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getPrayerBookMarkError, error: e.toString(),errorData: null));
    }
  }

  Future<void> getAllPrayerBookmark1() async {
    // emit(state.copyWith(status: LiveLikeIronMenStatus.getPrayerBookMarkLoading1));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getPrayerBookmarkApi();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getPrayerBookMarkSuccess1,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getPrayerBookMarkError1,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getPrayerBookMarkError1, error: e.toString(),errorData: null));
    }
  }

/*  Future<void> addBookmark(String bookmark_type,String post_id) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.addBookMarkLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.addBookmarkApi(bookmark_type, post_id);
      emit(state.copyWith(status: LiveLikeIronMenStatus.addBookMarkSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.addBookMarkError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.addBookMarkError, error: e.toString(),errorData: null));
    }
  }*/
  Future<void> addBookmarkCall(String bookmark_type,String admin_post_id) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.addBookMarkLoading));
    try {
      ResponseData responseData = await repository.addBookmarkApi(bookmark_type, admin_post_id);
      emit(state.copyWith(status: LiveLikeIronMenStatus.addBookMarkSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      emit(state.copyWith(status: LiveLikeIronMenStatus.addBookMarkError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.addBookMarkError, error: e.toString(),errorData: null));
    }
  }

  Future<void> removeBookmarkHomePageCall({required String postId}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.removeBookmarkHomePageLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.removeBookmarkApi(postId:postId);
      emit(state.copyWith(status: LiveLikeIronMenStatus.removeBookmarkHomePageSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.removeBookmarkHomePageError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.removeBookmarkHomePageError, error: e.toString(),errorData: null));
    }
  }

  Future<void> removeBookmark({required String postId}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.removeBookmarkLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.removeBookmarkApi(postId:postId);
      emit(state.copyWith(status: LiveLikeIronMenStatus.removeBookmarkSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.removeBookmarkError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.removeBookmarkError, error: e.toString(),errorData: null));
    }
  }

  Future<void> removePrayerBookmark({required String postId}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.removePrayerBookmarkLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.removeBookmarkApi(postId:postId);
      emit(state.copyWith(status: LiveLikeIronMenStatus.removePrayerBookmarkSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.removePrayerBookmarkError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.removePrayerBookmarkError, error: e.toString(),errorData: null));
    }
  }

  Future<void> removePrayerBookmark1({required String postId}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.removePrayerBookmarkLoading1));
    try{
      print("trycubit");
      ResponseData responseData = await repository.removeBookmarkApi(postId:postId);
      emit(state.copyWith(status: LiveLikeIronMenStatus.removePrayerBookmarkSuccess1,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.removePrayerBookmarkError1,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.removePrayerBookmarkError1, error: e.toString(),errorData: null));
    }
  }

  Future<void> getSubmittedDevotion() async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getSubmittedDevotionLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getSubmittedDevotionApi();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getSubmittedDevotionSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getSubmittedDevotionError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getSubmittedDevotionError, error: e.toString(),errorData: null));
    }
  }

  Future<void> getSubmittedDevotion1() async {
    // emit(state.copyWith(status: LiveLikeIronMenStatus.getSubmittedDevotionLoading1));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getSubmittedDevotionApi();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getSubmittedDevotionSuccess1,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getSubmittedDevotionError1,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getSubmittedDevotionError1, error: e.toString(),errorData: null));
    }
  }

  Future<void> reportComment({required String postId, required String commentId}) async{
    emit(state.copyWith(status: LiveLikeIronMenStatus.reportCommentLoading));
    try{
      ResponseData responseData = await repository.reportCommentApi(postId: postId, commentId: commentId);
      emit(state.copyWith(status: LiveLikeIronMenStatus.reportCommentSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      emit(state.copyWith(status: LiveLikeIronMenStatus.reportCommentError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.reportCommentError,error: e.toString(),errorData: null));
    }
  }

  Future<void> getAllPrayerComments({required String postId}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getAllPrayerCommentsLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getAllPrayerCommentApi(postId: postId);
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllPrayerCommentsSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllPrayersError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getAllPrayersError, error: e.toString(),errorData: null));
    }
  }

  Future<void> addCommentToPrayer(Map<String, dynamic> addCommentData) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.addCommentPrayerLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.addCommentToPrayerApi(addCommentData);
      emit(state.copyWith(status: LiveLikeIronMenStatus.addCommentPrayerSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.addCommentPrayerError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.addCommentPrayerError, error: e.toString(),errorData: null));
    }
  }

  Future<void> addCommentToPrayer1(Map<String, dynamic> addCommentData) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.addCommentPrayerLoading1));
    try{
      print("trycubit");
      ResponseData responseData = await repository.addCommentToPrayerApi(addCommentData);
      emit(state.copyWith(status: LiveLikeIronMenStatus.addCommentPrayerSuccess1,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.addCommentPrayerError1,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.addCommentPrayerError1, error: e.toString(),errorData: null));
    }
  }

  Future<void> getDocuments() async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getDocumentsLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getDocumentsApi();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDocumentsSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDocumentsError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDocumentsError, error: e.toString(),errorData: null));
    }
  }

  Future<void> getDocumentDetail({required String documentId}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getDocumentDetailLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getDocumentDetailApi(documentId: documentId);
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDocumentDetailSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDocumentDetailError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getDocumentDetailError, error: e.toString(),errorData: null));
    }
  }

  Future<void> getVideos() async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getVideoLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getVideosApi();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getVideoSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getVideoError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getVideoError, error: e.toString(),errorData: null));
    }
  }


  Future<void> getVideoDetail({required String videoId}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getVideoDetailLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getVideoDetailApi(videoId: videoId);
      emit(state.copyWith(status: LiveLikeIronMenStatus.getVideoDetailSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getVideoDetailError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getVideoDetailError, error: e.toString(),errorData: null));
    }
  }


  Future<void> getHtmlDocuments() async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getHtmlDocLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getHtmlDocApi();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getHtmlDocSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getHtmlDocError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getHtmlDocError, error: e.toString(),errorData: null));
    }
  }

  Future<void> getHtmlDocDetail({required String documentId}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getHtmlDocDetailLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getHtmlDocDetailApi(documentId: documentId);
      emit(state.copyWith(status: LiveLikeIronMenStatus.getHtmlDocDetailSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getHtmlDocDetailError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getHtmlDocDetailError, error: e.toString(),errorData: null));
    }
  }



  Future<void> getTermsAndCondition({required String contentType}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getContentLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getTermsAndCondition(contentType: contentType);
      emit(state.copyWith(status: LiveLikeIronMenStatus.getContentSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getContentError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getContentError, error: e.toString(),errorData: null));
    }
  }

  Future<void> editPrayerRequest({required Map<String, dynamic> editMyPrayerData}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.editMyPrayerLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.updateMyPrayerRequestApi(editMyPrayerData:editMyPrayerData);
      emit(state.copyWith(status: LiveLikeIronMenStatus.editMyPrayerSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.editMyPrayerError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.editMyPrayerError, error: e.toString(),errorData: null));
    }
  }

  Future<void> deletePrayerRequest2(String id) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.deleteMyPrayerLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.deleteMyPrayerApi(id);
      emit(state.copyWith(status: LiveLikeIronMenStatus.deleteMyPrayerSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.deleteMyPrayerError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.deleteMyPrayerError, error: e.toString(),errorData: null));
    }
  }

  Future<void> deletePrayerRequest1(String id) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.deleteMyPrayerLoading1));
    try{
      print("trycubit");
      ResponseData responseData = await repository.deleteMyPrayerApi(id);
      emit(state.copyWith(status: LiveLikeIronMenStatus.deleteMyPrayerSuccess1,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.deleteMyPrayerError1,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.deleteMyPrayerError1, error: e.toString(),errorData: null));
    }
  }



  Future<void> reportCommentToPrayer({required String postId, required String commentId}) async{
    emit(state.copyWith(status: LiveLikeIronMenStatus.reportCommentToPrayerLoading));
    try{
      ResponseData responseData = await repository.reportCommentToPrayerApi(postId: postId, commentId: commentId);
      emit(state.copyWith(status: LiveLikeIronMenStatus.reportCommentToPrayerSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      emit(state.copyWith(status: LiveLikeIronMenStatus.reportCommentToPrayerError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.reportCommentToPrayerError,error: e.toString(),errorData: null));
    }
  }

  Future<void> reportCommentToPrayer1({required String postId, required String commentId}) async{
    emit(state.copyWith(status: LiveLikeIronMenStatus.reportCommentToPrayerLoading1));
    try{
      ResponseData responseData = await repository.reportCommentToPrayerApi(postId: postId, commentId: commentId);
      emit(state.copyWith(status: LiveLikeIronMenStatus.reportCommentToPrayerSuccess1,responseData: responseData));
    }
    on ErrorData catch (errorData){
      emit(state.copyWith(status: LiveLikeIronMenStatus.reportCommentToPrayerError1,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.reportCommentToPrayerError1,error: e.toString(),errorData: null));
    }
  }

  Future<void> logout() async{
    emit(state.copyWith(status: LiveLikeIronMenStatus.logoutLoading));
    try{
      ResponseData responseData = await repository.logoutApi();
      emit(state.copyWith(status: LiveLikeIronMenStatus.logoutSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      emit(state.copyWith(status: LiveLikeIronMenStatus.logoutError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.logoutError,error: e.toString(),errorData: null));
    }
  }

  // Future<void> delete({required String postId, required String commentId}) async{
  //   emit(state.copyWith(status: LiveLikeIronMenStatus.deleteLoading));
  //   try{
  //     ResponseData responseData = await repository.deleteApi();
  //     emit(state.copyWith(status: LiveLikeIronMenStatus.deleteSuccess,responseData: responseData));
  //   }
  //   on ErrorData catch (errorData){
  //     emit(state.copyWith(status: LiveLikeIronMenStatus.deleteError,errorData: errorData,error: null));
  //   }
  //   catch(e){
  //     emit(state.copyWith(status: LiveLikeIronMenStatus.deleteError,error: e.toString(),errorData: null));
  //   }
  // }

  Future<void> deletePrayerRequestComment(Map<String,dynamic> deleteCommentData) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.deletePrayerRequestCommentLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.deletePrayerCommentApi(deleteCommentData);
      emit(state.copyWith(status: LiveLikeIronMenStatus.deletePrayerRequestCommentSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.deletePrayerRequestCommentError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.deletePrayerRequestCommentError, error: e.toString(),errorData: null));
    }
  }

  Future<void> deletePrayerRequestComment1(Map<String,dynamic> deleteCommentData) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.deletePrayerRequestCommentLoading1));
    try{
      print("trycubit");
      ResponseData responseData = await repository.deletePrayerCommentApi(deleteCommentData);
      emit(state.copyWith(status: LiveLikeIronMenStatus.deletePrayerRequestCommentSuccess1,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.deletePrayerRequestCommentError1,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.deletePrayerRequestCommentError1, error: e.toString(),errorData: null));
    }
  }

  Future<void> editPrayerRequestComment(Map<String,dynamic> deleteCommentData) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.editPrayerRequestCommentLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.editPrayerCommentApi(deleteCommentData);
      emit(state.copyWith(status: LiveLikeIronMenStatus.editPrayerRequestCommentSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.editPrayerRequestCommentError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.editPrayerRequestCommentError, error: e.toString(),errorData: null));
    }
  }

  Future<void> deleteAccount() async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.deleteAccountLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.deleteAccountApi();
      emit(state.copyWith(status: LiveLikeIronMenStatus.deleteAccountSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.deleteAccountError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.deleteAccountError, error: e.toString(),errorData: null));
    }
  }


  Future<void> deleteDevotionComment(Map<String,dynamic> deleteCommentData) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.deleteDevotionalCommentLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.deleteDevotionCommentApi(deleteCommentData);
      emit(state.copyWith(status: LiveLikeIronMenStatus.deleteDevotionalCommentSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.deleteDevotionalCommentError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.deleteDevotionalCommentError, error: e.toString(),errorData: null));
    }
  }

  Future<void> editDevotionComment(Map<String,dynamic> editCommentData) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.editDevotionalCommentLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.editDevotionalCommentApi(editCommentData);
      emit(state.copyWith(status: LiveLikeIronMenStatus.editDevotionalCommentSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.editDevotionalCommentError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.editDevotionalCommentError, error: e.toString(),errorData: null));
    }
  }

  Future<void> addPrayerBookmark(Map<String,dynamic> prayerBookmarkData) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.addPrayerBookmarkLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.addBookmarkPrayerRequestApi(prayerBookmarkData);
      emit(state.copyWith(status: LiveLikeIronMenStatus.addPrayerBookmarkSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.addPrayerBookmarkError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.addPrayerBookmarkError, error: e.toString(),errorData: null));
    }
  }


  // Future<void> removeBookmark2({required String postId}) async {
  //   emit(state.copyWith(status: LiveLikeIronMenStatus.removeBookmarkHomePageLoading));
  //   try{
  //     print("trycubit");
  //     ResponseData responseData = await repository.removeBookmarkApi(postId:postId);
  //     emit(state.copyWith(status: LiveLikeIronMenStatus.removeBookmarkHomePageSuccess,responseData: responseData));
  //   }
  //   on ErrorData catch (errorData){
  //     print("errordatacubit");
  //     emit(state.copyWith(status: LiveLikeIronMenStatus.removeBookmarkHomePageError,errorData: errorData,error: null));
  //   }
  //   catch(e){
  //     emit(state.copyWith(status: LiveLikeIronMenStatus.removeBookmarkHomePageError, error: e.toString(),errorData: null));
  //   }
  // }

  Future<void> getAllNotification() async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getNotificationLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getAllNotificationApi();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getNotificationSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getNotificationError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getNotificationError, error: e.toString(),errorData: null));
    }
  }

  Future<void> deleteDevotion({required String postId}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.deleteDevotionLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.deleteDevotionApi(postId:postId);
      emit(state.copyWith(status: LiveLikeIronMenStatus.deleteDevotionSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.deleteDevotionError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.deleteDevotionError, error: e.toString(),errorData: null));
    }
  }


  Future<void> editDevotion({required Map<String,dynamic> editDevotionData}) async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.editDevotionLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.editDevotionApi(editDevotionData:editDevotionData);
      emit(state.copyWith(status: LiveLikeIronMenStatus.editDevotionSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.editDevotionError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.editDevotionError, error: e.toString(),errorData: null));
    }
  }


  Future<void> getSupportVideo() async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getSupportLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getSupportVideoApi();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getSupportSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getSupportError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getSupportError, error: e.toString(),errorData: null));
    }
  }

  Future<void> getSupportURL() async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getSupportURLLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getSupportURL();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getSupportURLSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getSupportURLError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getSupportURLError, error: e.toString(),errorData: null));
    }
  }

  Future<void> getHomeScreenBanner() async {
    emit(state.copyWith(status: LiveLikeIronMenStatus.getHomeScreenBannerLoading));
    try{
      print("trycubit");
      ResponseData responseData = await repository.getHomeScreenBannerApi();
      emit(state.copyWith(status: LiveLikeIronMenStatus.getHomeScreenBannerSuccess,responseData: responseData));
    }
    on ErrorData catch (errorData){
      print("errordatacubit");
      emit(state.copyWith(status: LiveLikeIronMenStatus.getHomeScreenBannerError,errorData: errorData,error: null));
    }
    catch(e){
      emit(state.copyWith(status: LiveLikeIronMenStatus.getHomeScreenBannerError, error: e.toString(),errorData: null));
    }
  }
}

