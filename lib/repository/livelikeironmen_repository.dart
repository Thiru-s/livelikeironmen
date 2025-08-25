import 'dart:io';
import 'package:dio/dio.dart';
import 'package:live_like_iron_man_flutter/model/add_devotional_content_response.dart';
import 'package:live_like_iron_man_flutter/model/add_prayer_bookmark_response.dart';
import 'package:live_like_iron_man_flutter/model/add_prayer_comment_response.dart';
import 'package:live_like_iron_man_flutter/model/add_prayer_request_response.dart';
import 'package:live_like_iron_man_flutter/model/delete_account_response.dart';
import 'package:live_like_iron_man_flutter/model/delete_devotion_comment_response.dart';
import 'package:live_like_iron_man_flutter/model/delete_devotion_response.dart';
import 'package:live_like_iron_man_flutter/model/delete_prayer_comment_response.dart';
import 'package:live_like_iron_man_flutter/model/delete_prayer_response.dart';
import 'package:live_like_iron_man_flutter/model/edit_devotion_response.dart';
import 'package:live_like_iron_man_flutter/model/edit_prayer_request_response.dart';
import 'package:live_like_iron_man_flutter/model/emailverify_otp_response.dart';
import 'package:live_like_iron_man_flutter/model/forgot_password_response.dart';
import 'package:live_like_iron_man_flutter/model/get_all_bookmark_response.dart';
import 'package:live_like_iron_man_flutter/model/get_all_comment_response.dart';
import 'package:live_like_iron_man_flutter/model/get_all_notification_response.dart';
import 'package:live_like_iron_man_flutter/model/get_all_prayer_comment_response.dart';
import 'package:live_like_iron_man_flutter/model/get_all_support_response.dart';
import 'package:live_like_iron_man_flutter/model/get_content_response.dart';
import 'package:live_like_iron_man_flutter/model/get_daily_devotional_response.dart';
import 'package:live_like_iron_man_flutter/model/get_document_detail_response.dart';
import 'package:live_like_iron_man_flutter/model/get_document_response.dart';
import 'package:live_like_iron_man_flutter/model/get_html_doc_detail_response.dart';
import 'package:live_like_iron_man_flutter/model/get_prayer_bookmark_response.dart';
import 'package:live_like_iron_man_flutter/model/get_profile_response.dart';
import 'package:live_like_iron_man_flutter/model/get_read_all_notification_response.dart';
import 'package:live_like_iron_man_flutter/model/get_support_url_response.dart';
import 'package:live_like_iron_man_flutter/model/get_video_detail_response.dart';
import 'package:live_like_iron_man_flutter/model/getall_prayer_response.dart';
import 'package:live_like_iron_man_flutter/model/hit_like_response.dart';
import 'package:live_like_iron_man_flutter/model/login_response.dart';
import 'package:live_like_iron_man_flutter/model/get_all_my_prayer_request_response.dart';
import 'package:live_like_iron_man_flutter/model/post_data/add_devotional_content_data.dart';
import 'package:live_like_iron_man_flutter/model/remove_bookmark_response.dart';
import 'package:live_like_iron_man_flutter/model/report_comment_success.dart';
import 'package:live_like_iron_man_flutter/model/report_prayer_response.dart';
import 'package:live_like_iron_man_flutter/model/resend_otp_response.dart';
import 'package:live_like_iron_man_flutter/model/sign_in_response.dart';
import 'package:live_like_iron_man_flutter/model/sign_up_response.dart';
import 'package:live_like_iron_man_flutter/model/submit_devotion_response.dart';
import 'package:live_like_iron_man_flutter/model/update_profile_response.dart';
import 'package:live_like_iron_man_flutter/model/verify_user_response.dart';
import 'package:live_like_iron_man_flutter/repository/api_service.dart';
import 'package:live_like_iron_man_flutter/repository/response_status.dart';
import 'package:live_like_iron_man_flutter/utils/constants.dart';
import 'package:live_like_iron_man_flutter/utils/shared_preference.dart';
import 'package:path/path.dart';
import 'package:velocity_x/velocity_x.dart';

import '../model/get_home_screen_banner_response.dart';

class LiveLikeIronMenRepository {
  String? token;

  LiveLikeIronMenRepository() {
    token = PreferenceManager.getStringValue(key: TOKEN);
  }

  String getToken() {
    print('token123:$token');
    return token = PreferenceManager.getStringValue(key: TOKEN) ?? '';
  }


  // Social  Sign up
  Future<ResponseData> signIn(String userName, String password) async {
    try {
      final response = await ApiService()
          .sendRequest
          .post("/LiveLikeIronMen_Security_WS/login/authentication",
          data: {
            "username": userName,
            "password": password,
          });
      return ResponseData(
          statusCode: response.statusCode,
          response: SignInResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> logIn(Map<String,dynamic> loginDetails,String token) async{
    try{
      final response = await ApiService(
        token: token
      ).sendRequest.post(
        "/api/login",
        data: loginDetails,
      );
      return ResponseData(
        statusCode: response.statusCode,
        response: LoginResponse.fromJson(response.data));
    } on DioException catch (e){
      throw ErrorData(message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }

  }

  Future<ResponseData> signUp(Map<String,dynamic> signUpDetails,String token) async{
    try{
      final response = await ApiService().sendRequest.post(
          "/api/sign-up",
         data: signUpDetails,
      );
         return ResponseData(
             statusCode: response.statusCode,
             response: SignUpResponse.fromJson(response.data),
         );
    } on DioException catch(e){
      throw ErrorData(message: e.response!.data['message'],code: e.response!.statusCode);
    }
    on Exception catch (_){
      rethrow;
    }
  }

  Future<ResponseData> verifyUser(String otp, String token,deviceToken) async{
    try{
      print("try");
      print(otp);
      print(token);
      final response = await ApiService(
        token: token
      ).sendRequest.post(
          "/api/verify-user",
          data: {
            "otp": otp,
            "device_token":deviceToken
          },
      );
      print("response");
      print(response.data);
      return ResponseData(
          statusCode: response.statusCode,
          response: VerifyUserResponse.fromJson(response.data),
      );

    } on DioException catch(e){
      print("dio exception");
      throw ErrorData(message: e.response!.data['message'],code: e.response!.statusCode);
    }
    on Exception catch (_){
      rethrow;
    }
  }

  Future<ResponseData> forgotPassword(String email) async{
    try{
      print("tryrepo");
      print(email);
      final response = await ApiService().sendRequest.post(
        "/api/send-otp",
        data: {"email": email},
      );
      print("response");
      print(response.data);
      return ResponseData(
        statusCode: response.statusCode,
        response: ForgotPasswordResponse.fromJson(response.data),
      );
    } on DioException catch(e){
      print("dio exception");
      throw ErrorData(message: e.response!.data['message'],code: e.response!.statusCode);
    }
    on Exception catch (_){
      rethrow;
    }
  }

  Future<ResponseData> emailVerifyOtp(String otp, String token) async{
    // String token = "";

    try{
      print("tryrepo");
      print(otp);
      final response = await ApiService(
        token: token,
      ).sendRequest.post(
        "/api/submit-otp",
        data: {
          "otp": otp,
        },
      );
      print("response");
      print(response.data);
      return ResponseData(
        statusCode: response.statusCode,
        response: EmailVerifyOtpResponse.fromJson(response.data),
      );
    } on DioException catch(e){
      print("dio exception");
      throw ErrorData(message: e.response!.data['message'],code: e.response!.statusCode);
    }
    on Exception catch (_){
      rethrow;
    }
  }

  Future<ResponseData> resetPassword(Map<String,dynamic> resetDetails) async{
    try{
      print("tryrepo");
      print(resetDetails);
      final response = await ApiService().sendRequest.post(
        "/api/reset-password",
        data: resetDetails,
      );
      print("response");
      print(response.data);
      return ResponseData(
        statusCode: response.statusCode,
        response: response.data["message"],
      );
    } on DioException catch(e){
      print("dio exception");
      throw ErrorData(message: e.response!.data['message'],code: e.response!.statusCode);
    }
    on Exception catch (_){
      rethrow;
    }
  }

  Future<ResponseData> changePassword(Map<String,dynamic> changePasswordDetails, String token) async{
    try{
      print("tryrepo");
      print(changePasswordDetails);
      final response = await ApiService(
        token: token,
      ).sendRequest.post(
        "/api/change-password",
        data: changePasswordDetails,
      );
      print("response");
      print(response.data);
      return ResponseData(
        statusCode: response.statusCode,
        response: response.data["message"],
      );
    } on DioException catch(e){
      print("dio exception");
      throw ErrorData(message: e.response!.data['message'],code: e.response!.statusCode);
    }
    on Exception catch (_){
      rethrow;
    }
  }

  Future<ResponseData> resendOtp(String email,{required String resendOtpToken}) async{
    try{
      print("tryrepo");
      print(email);
      print(token);
      final response = await ApiService(
         // token: token
         token: resendOtpToken
      ).sendRequest.post(
        "/api/send-otp",
        data: {
          "email": email
        },
      );
      print("response");
      print(response.data);
      return ResponseData(
        statusCode: response.statusCode,
        response: ResendOtpResponse.fromJson(response.data),
      );
    } on DioException catch(e){
      print("dio exception");
      throw ErrorData(message: e.response!.data['message'],code: e.response!.statusCode);
    }
    on Exception catch (_){
      rethrow;
    }
  }

  Future<ResponseData> resendOtp2(String email,{required String resendOtpToken}) async{
    try{
      print("tryrepo");
      print(email);
      print(token);
      final response = await ApiService(
        // token: resendOtpToken
        token: resendOtpToken
      ).sendRequest.post(
        "/api/resend-user-verification",
        data: {
          "email": email
        },
      );
      print("response");
      print(response.data);
      return ResponseData(
        statusCode: response.statusCode,
        response: ResendOtpResponse.fromJson(response.data),
      );
    }
    on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
        print("Dio Exception: ${e.response!.data}");
        throw ErrorData(message: e.response!.data['message'], code: e.response!.statusCode);
      } else {
        print("Dio Exception: No response from server");
        throw ErrorData(message: "No response from server", code: null);
      }
    }

    on Exception catch (_){
      rethrow;
    }
  }

  Future<ResponseData> updateProfile({required String firstName,required String lastName,
    required String phone,required String countryCode,required String countryDescription,File? image}) async {
    print('imageAPI:$image');

    String fileName = "";
    if (image != null) {
      fileName = image.path.split('/').last;
    } else {
      fileName = "";
      print("1234567890");
    }

    FormData formData;
    if(image!=null){
       formData = FormData.fromMap({

        "image": await MultipartFile.fromFile(image.path, filename: fileName),
        "first_name": firstName,
        "last_name":lastName,
        "phone": phone,
        "country_code": countryCode,
        "country_description": countryDescription,
      });
      print('formData:$formData');
    }else{
       formData = FormData.fromMap({
        "first_name": firstName,
        "last_name":lastName,
        "phone": phone,
         "country_code": countryCode,
         "country_description": countryDescription,
      });
      print('formData:$formData');
    }
    // FormData formData = FormData.fromMap({
    //
    //   "image": await MultipartFile.fromFile(image.path, filename: fileName),
    //   "first_name": firstName,
    //   "last_name":lastName,
    //   "phone": phone,
    // });
    // print('formData:$formData');
    try{
      final response = await ApiService(token:  getToken()).sendRequest.post("/api/update-profile",
        data: formData,
      );
      return ResponseData(
        statusCode: response.statusCode,
        response: UpdateProfileResponse.fromJson(response.data),
      );
    } on DioException catch(e){
      throw ErrorData(message: e.response!.data['message'],code: e.response!.statusCode);
    }
    on Exception catch (_){
      rethrow;
    }
  }

  Future<ResponseData> getProfile() async {
    try{
      final response = await ApiService(token: getToken()).sendRequest.get(
        "/api/get-profile",
      );
      print("response");
      print(response.data);
      return ResponseData(
        statusCode: response.statusCode,
        response: GetProfileResponse.fromJson(response.data),
      );
    } on DioException catch(e){
      print("dio exception");
      throw ErrorData(message: e.response!.data['message'],code: e.response!.statusCode);
    }
    on Exception catch (_){
      rethrow;
    }
  }

  Future<ResponseData> getAllPrayerRequest() async {
    try{
      final response = await ApiService(token: getToken()).sendRequest.get("/api/get-all-requests",);
      return ResponseData(
        statusCode: response.statusCode,
        response: GetAllPrayerResponse.fromJson(response.data),
      );
    } on DioException catch(e){
      print("dio exception");
      throw ErrorData(message: e.response!.data['message'],code: e.response!.statusCode);
    }
    on Exception catch (_){
      rethrow;
    }
  }

  Future<ResponseData> addPrayerRequest(Map<String,dynamic> addPrayerDetails) async {
    try{
      print("addPrayerDetails:$addPrayerDetails");
      final response = await ApiService(token: getToken()).sendRequest.post("/api/add-prayer-request",data: addPrayerDetails);
      return ResponseData(
        statusCode: response.statusCode,
        response: AddPrayerRequestResponse.fromJson(response.data),
      );
    } on DioException catch(e){
      print("dio exception");
      throw ErrorData(message: e.response!.data['message'],code: e.response!.statusCode);
    }
    on Exception catch (_){
      rethrow;
    }
  }

  Future<ResponseData> hitPrayer(String postId, bool isPrayed) async {
    print('postId:$postId');
    print('isPrayed:$isPrayed');
    try {
      final response = await ApiService(token: getToken()).sendRequest.post('/api/add-prayer',
          data: {
            "post_id": postId,
            "is_prayed": isPrayed,
         });
      return ResponseData(
          statusCode: response.statusCode, response: response.data["message"]);
     } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
     } on Exception catch (_) {
      rethrow;
     }
   }

  // Future<ResponseData> reportPrayer(String postId) async {
  Future<ResponseData> reportPrayer({required Map<String,dynamic> reportData}) async {
    try {
      final response = await ApiService(token: getToken()).sendRequest.post('/api/report-prayer',
          data: reportData);
      // data: {
      //       "post_id": postId,
      //     });
      return ResponseData(
          statusCode: response.statusCode, response: ReportPrayerResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> addDevotionContentApi(AddDevotionalContentData addDevotionalContentData) async{
    try{
      FormData formData;
      // Convert the list of integers to a comma-separated string

      formData = FormData.fromMap({
        "title": addDevotionalContentData.title,
        "description":addDevotionalContentData.description,
        "author":addDevotionalContentData.author,
        "sculpture":addDevotionalContentData.sculpture,
        "url":addDevotionalContentData.url.toString(),
      });


      if (addDevotionalContentData.imageFile != null) {
        String basename =
        basenameWithoutExtension(addDevotionalContentData.imageFile!.path);
        formData.files.add(MapEntry(
            'image',
            await MultipartFile.fromFile(addDevotionalContentData.imageFile!.path,
                filename: basename)));
      }

      final response = await ApiService(token: getToken()).sendRequest.post(
        ADD_DEVOTIONAL_POST,
        data: formData,
      );
      return ResponseData(
        statusCode: response.statusCode,
        response: AddDevotionalContentResponse.fromJson(response.data),
      );
    } on DioException catch(e){
      throw ErrorData(message: e.response!.data['message'],code: e.response!.statusCode);
    }
    on Exception catch (_){
      rethrow;
    }
  }

  Future<ResponseData> getDailyDevotionalList({String date = ""}) async {
    String url = GET_DAILY_DEVOTIONAL;

    print(date+" this is date");
    if(date.isNotEmptyAndNotNull){

      url = "$GET_DAILY_DEVOTIONAL/$date";
    }
    try {
      final response = await ApiService(token: getToken()
      ).sendRequest.get(url);
      return ResponseData(
          statusCode: response.statusCode,
          response: GetDailyDevotionalResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> hitLikeOrUnlikeApi(Map<String, dynamic> hitLikeData) async {
    print('hitLikeData:$hitLikeData');
    try {
      final response = await ApiService(token: getToken()
      ).sendRequest.post(ADD_LIKE_OR_COMMENT,data: hitLikeData);
      return ResponseData(
          statusCode: response.statusCode,
          response: HitLikeResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> getAllCommentsApi(
      {required String postId}) async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          "$GET_COMMENTS/$postId");
      return ResponseData(
          statusCode: response.statusCode,
          response: GetAllCommentsResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> addCommentApi(Map<String, dynamic> hitLikeData) async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.post(
          ADD_LIKE_OR_COMMENT,data: hitLikeData);
      return ResponseData(
          statusCode: response.statusCode,
          response: HitLikeResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }


  Future<ResponseData> getDevotionalBookmarkApi() async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          GET_DEVOTIONAL_BOOKMARK);
      return ResponseData(
          statusCode: response.statusCode,
          response: GetDevotionalBookmarkResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> getPrayerBookmarkApi() async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          GET_DEVOTIONAL_PRAYER);
      return ResponseData(
          statusCode: response.statusCode,
          response: GetPrayerBookmarkResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> addBookmarkApi(String bookmark_type,String admin_post_id) async {
    try {
      final response = await ApiService(token: getToken()).sendRequest.post(
          ADD_BOOKMARK,data: {
            "bookmark_type":bookmark_type,
             "admin_post_id":admin_post_id
      });
      return ResponseData(statusCode: response.statusCode, response: response.data["message"]);
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> removeBookmarkApi({required String postId}) async {
    print('postIdAPI:$postId');
    try {
      final response = await ApiService(token: getToken()).sendRequest.get("api/delete-bookmark/$postId",);
      return ResponseData(statusCode: response.statusCode, response: response.data["message"]);
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> getSubmittedDevotionApi() async {

    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          GET_SUBMITTED_DEVOTION);
      return ResponseData(
          statusCode: response.statusCode,
          response: GetSubmitDevotionResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

 /* // Get Order List
  Future<ResponseData> getOrderList() async {
    try {
      final response = await ApiService().sendRequest.get(
          "/$wsContext/api/scm/v2/orderSearch/U001?from=2024-01-01&to=2024-01-07");
      return ResponseData(
          statusCode: response.statusCode,
          response: OrderListResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  // search Order List
  Future<ResponseData> searchOrder(String customerPo) async {
    try {
      final response = await ApiService().sendRequest.get(
          "/$wsContext/api/scm/v2/orderSearch/U009?customer_po=$customerPo");
      return ResponseData(
          statusCode: response.statusCode,
          response: OrderListResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }
  Future<ResponseData> viewOrderDetails(String sqID) async {
    try {
      final response = await ApiService().sendRequest.get(
          "/$wsContext/api/scm/v2/order/viewSalesOrder/$sqID");
      return ResponseData(
          statusCode: response.statusCode,
          response: ViewOrderDetailedResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }
*/

  Future<ResponseData> getAllMyPrayerRequest() async {
    try{
      final response = await ApiService(token: getToken()).sendRequest.get("/api/my-prayer-requests",);
      return ResponseData(
        statusCode: response.statusCode,
        response: GetAllMyPrayerRequestResponse.fromJson(response.data),
      );
    } on DioException catch(e){
      print("dio exception");
      throw ErrorData(message: e.response!.data['message'],code: e.response!.statusCode);
    }
    on Exception catch (_){
      rethrow;
    }
  }

  Future<ResponseData> reportCommentApi({required String postId, required String commentId}) async {

    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.post(
          REPORT_COMMENT,
      data: {
            "admin_post_id":postId,
            "comment_id":commentId
      });
      return ResponseData(
          statusCode: response.statusCode,
          response: ReportCommentResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> getAllPrayerCommentApi(
      {required String postId}) async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          "$GET_ALL_PRAYER_COMMENT/$postId");
      return ResponseData(
          statusCode: response.statusCode,
          response: GetAllPrayerCommentResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> reportCommentToPrayerApi({required String postId, required String commentId}) async {

    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.post(
          REPORT_PRAYER_COMMENT,
          data: {
            "prayer_id":postId,
            "comment_id":commentId
          });
      return ResponseData(
          statusCode: response.statusCode,
          response: ReportCommentResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }


  Future<ResponseData> addCommentToPrayerApi(Map<String, dynamic> hitLikeData) async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.post(
          ADD_COMMENT_TO_PRAYER,data: hitLikeData);
      return ResponseData(
          statusCode: response.statusCode,
          response: AddPrayerCommentResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> getDocumentsApi() async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          GET_DOCUMENTS);
      return ResponseData(
          statusCode: response.statusCode,
          response: GetDocumentOrVideoResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }


  Future<ResponseData> getDocumentDetailApi({required String documentId}) async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          "$GET_DOCUMENT_DETAIL$documentId");
      return ResponseData(
          statusCode: response.statusCode,
          response: GetDocumentDetailResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> getVideosApi() async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          GET_VIDEOS);
      return ResponseData(
          statusCode: response.statusCode,
          response: GetDocumentOrVideoResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> getVideoDetailApi({required String videoId}) async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          "$GET_VIDEO_DETAIL$videoId");
      return ResponseData(
          statusCode: response.statusCode,
          response: GetVideoDetailResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> getHtmlDocApi() async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          GET_HTML_DOC);
      return ResponseData(
          statusCode: response.statusCode,
          response: GetDocumentOrVideoResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> getHtmlDocDetailApi({required String documentId}) async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          "$GET_HTML_DOC_DETAIL$documentId");
      return ResponseData(
          statusCode: response.statusCode,
          response: GetHtmlDocDetailResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }


  Future<ResponseData> getTermsAndCondition({required String contentType}) async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          "$GET_CONTENT$contentType");
      return ResponseData(
          statusCode: response.statusCode,
          response: GetContentResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> updateMyPrayerRequestApi(
      {required Map<String, dynamic> editMyPrayerData}) async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.post(
          EDIT_MY_PRAYER_REQUEST,data: editMyPrayerData);
      return ResponseData(
          statusCode: response.statusCode,
          response: EditPrayerRequestResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> deleteMyPrayerApi(
      String id) async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          "$DELETE_PRAYER_REQUEST$id");
      return ResponseData(
          statusCode: response.statusCode,
          response: DeletePrayerResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> logoutApi() async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          LOGOUT_ACCOUNT);
      return ResponseData(
          statusCode: response.statusCode,
          response: DeletePrayerResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }


  Future<ResponseData> deletePrayerCommentApi(Map<String,dynamic> deleteCommentData) async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.post(
          DELETE_PRAYER_COMMENT,data: deleteCommentData);
      return ResponseData(
          statusCode: response.statusCode,
          response: DeletePrayerCommentResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> editPrayerCommentApi(Map<String,dynamic> editPrayerCommentData) async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.post(
          EDIT_PRAYER_COMMENT,data: editPrayerCommentData);
      return ResponseData(
          statusCode: response.statusCode,
          response: EditPrayerRequestResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> deleteAccountApi() async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          DELETE_ACCOUNT);
      return ResponseData(
          statusCode: response.statusCode,
          response: DeleteAccountResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> deleteDevotionCommentApi(Map<String,dynamic> deleteCommentData) async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.post(
          DELETE_DEVOTIONAL_COMMENT,data: deleteCommentData);
      return ResponseData(
          statusCode: response.statusCode,
          response: DeleteDevotionCommentResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> editDevotionalCommentApi(Map<String,dynamic> editPrayerCommentData) async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.post(
          EDIT_DEVOTIONAL_COMMENT,data: editPrayerCommentData);
      return ResponseData(
          statusCode: response.statusCode,
          response: EditPrayerRequestResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> addBookmarkPrayerRequestApi(Map<String,dynamic> prayerBookmarkData) async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.post(
          ADD_BOOKMARK,data: prayerBookmarkData);
      return ResponseData(
          statusCode: response.statusCode,
          response: AddPrayerBookmarkResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> getAllNotificationApi() async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          GET_ALL_NOTIFICATION);
      return ResponseData(
          statusCode: response.statusCode,
          response: GetAllNotificationResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> readAllNotification() async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          GET_READ_ALL_NOTIFICATION);
      return ResponseData(
          statusCode: response.statusCode,
          response: GetReadAllNotificationResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> editDevotionApi({required Map<String,dynamic> editDevotionData}) async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.post(
          EDIT_DEVOTION,data: editDevotionData);
      return ResponseData(
          statusCode: response.statusCode,
          response: EditDevotionResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> deleteDevotionApi({required String postId}) async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          "$DELETE_DEVOTION/$postId");
      return ResponseData(
          statusCode: response.statusCode,
          response: DeleteDevotionResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> getSupportVideoApi() async {
    try {
      final response = await ApiService(
          token: getToken()
      ).sendRequest.get(
          GET_ALL_SUPPORT_);
      return ResponseData(
          statusCode: response.statusCode,
          response: GetAllSupportResponse.fromJson(response.data));
    } on DioException catch (e) {
      throw ErrorData(
          message: e.response!.data['message'], code: e.response!.statusCode);
    } on Exception catch (_) {
      rethrow;
    }
  }

  Future<ResponseData> getSupportURL() async {
    try{
      final response = await ApiService(token: getToken()).sendRequest.get("/api/get-active-store-url",);
      return ResponseData(
        statusCode: response.statusCode,
        response: GetSupportUrlResponse.fromJson(response.data),
      );
    } on DioException catch(e){
      print("dio exception");
      throw ErrorData(message: e.response!.data['message'],code: e.response!.statusCode);
    }
    on Exception catch (_){
      rethrow;
    }
  }

  Future<ResponseData> getHomeScreenBannerApi() async {
  try{
      final response = await ApiService(token: getToken()).sendRequest.get("/api/get-home-screen-banner",);
      return ResponseData(
        statusCode: response.statusCode,
        response: GetHomeScreenBannerResponse.fromJson(response.data),
      );
    } on DioException catch(e){
      print("dio exception");
      throw ErrorData(message: e.response!.data['message'],code: e.response!.statusCode);
    }
    on Exception catch (_){
      rethrow;
    }
  }
}