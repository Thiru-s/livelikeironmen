
part of 'live_like_iron_men_cubit.dart';





enum LiveLikeIronMenStatus {
  initial,


  loginLoading,
  loginSuccess,
  loginError,

  signUpLoading,
  signUpSuccess,
  signUpError,

  verifyUserLoading,
  verifyUserSuccess,
  verifyUserError,

  emailVerifyLoading,
  emailVerifySuccess,
  emailVerifyError,

  forgotPasswordLoading,
  forgotPasswordSuccess,
  forgotPasswordError,

  resetPasswordLoading,
  resetPasswordSuccess,
  resetPasswordError,

  resendOtpLoading,
  resendOtpSuccess,
  resendOtpError,

  resendOtpLoading1,
  resendOtpSuccess1,
  resendOtpError1,

  changePasswordLoading,
  changePasswordSuccess,
  changePasswordError,

  getProfileLoading,
  getProfileSuccess,
  getProfileError,

  getProfileLoading1,
  getProfileSuccess1,
  getProfileError1,

  updateProfileLoading,
  updateProfileSuccess,
  updateProfileError,

  getAllPrayersLoading,
  getAllPrayersSuccess,
  getAllPrayersError,

  getAllPrayersLoading1,
  getAllPrayersSuccess1,
  getAllPrayersError1,

  addPrayerRequestLoading,
  addPrayerRequestSuccess,
  addPrayerRequestError,

  orderListLoading,
  orderListSuccess,
  orderListError,

  searchOrderLoading,
  searchOrderSuccess,
  searchOrderError,

  viewOrderDetailsLoading,
  viewOrderDetailsSuccess,
  viewOrderDetailsError,

  getAllCategoryLoading,
  getAllCategorySuccess,
  getAllCategoryError,

  productListLoading,
  productListSuccess,
  productListError,

  getCustomerListLoading,
  getCustomerListSuccess,
  getCustomerListError,

  shippingAddressLoading,
  shippingAddressSuccess,
  shippingAddressError,

  hitPrayerLoading,
  hitPrayerSuccess,
  hitPrayerError,

  hitPrayerLoading1,
  hitPrayerSuccess1,
  hitPrayerError1,

  hitPrayerLoading2,
  hitPrayerSuccess2,
  hitPrayerError2,

  reportPrayerLoading,
  reportPrayerSuccess,
  reportPrayerError,

  addDevotionalLoading,
  addDevotionalSuccess,
  addDevotionalError,

  getDailyDevotionalLoading,
  getDailyDevotionalSuccess,
  getDailyDevotionalError,

  getDailyDevotionalLoading1,
  getDailyDevotionalSuccess1,
  getDailyDevotionalError1,

  hitLikeLoading,
  hitLikeSuccess,
  hitLikeError,

  hitLikeLoading1,
  hitLikeSuccess1,
  hitLikeError1,

  hitLikeBookmarkLoading,
  hitLikeBookmarkSuccess,
  hitLikeBookmarkError,

  addCommentLoading,
  addCommentSuccess,
  addCommentError,

  getAllCommentsLoading,
  getAllCommentsSuccess,
  getAllCommentsError,

  getDevotionalBookMarkLoading,
  getDevotionalBookMarkSuccess,
  getDevotionalBookMarkError,

  getDevotionalBookMarkLoading1,
  getDevotionalBookMarkSuccess1,
  getDevotionalBookMarkError1,

  getPrayerBookMarkLoading,
  getPrayerBookMarkSuccess,
  getPrayerBookMarkError,

  getPrayerBookMarkLoading1,
  getPrayerBookMarkSuccess1,
  getPrayerBookMarkError1,

  addBookMarkLoading,
  addBookMarkSuccess,
  addBookMarkError,

  removeBookmarkHomePageLoading,
  removeBookmarkHomePageSuccess,
  removeBookmarkHomePageError,

  removeBookmarkLoading,
  removeBookmarkSuccess,
  removeBookmarkError,

  removePrayerBookmarkLoading,
  removePrayerBookmarkSuccess,
  removePrayerBookmarkError,

  removePrayerBookmarkLoading1,
  removePrayerBookmarkSuccess1,
  removePrayerBookmarkError1,

  getSubmittedDevotionLoading,
  getSubmittedDevotionSuccess,
  getSubmittedDevotionError,

  getSubmittedDevotionLoading1,
  getSubmittedDevotionSuccess1,
  getSubmittedDevotionError1,

  getBookmarkLoading1,
  getBookmarkSuccess1,
  getBookmarkError1,

  getAllMyPrayersLoading,
  getAllMyPrayersSuccess,
  getAllMyPrayersError,

  getAllMyPrayersLoading1,
  getAllMyPrayersSuccess1,
  getAllMyPrayersError1,

  reportCommentLoading,
  reportCommentSuccess,
  reportCommentError,

  getAllPrayerCommentsLoading,
  getAllPrayerCommentsSuccess,
  getAllPrayerCommentsError,

  addCommentPrayerLoading,
  addCommentPrayerSuccess,
  addCommentPrayerError,

  addCommentPrayerLoading1,
  addCommentPrayerSuccess1,
  addCommentPrayerError1,

  getDocumentsLoading,
  getDocumentsSuccess,
  getDocumentsError,

  getDocumentDetailLoading,
  getDocumentDetailSuccess,
  getDocumentDetailError,

  getVideoLoading,
  getVideoSuccess,
  getVideoError,

  getVideoDetailLoading,
  getVideoDetailSuccess,
  getVideoDetailError,

  getHtmlDocLoading,
  getHtmlDocSuccess,
  getHtmlDocError,

  getHtmlDocDetailLoading,
  getHtmlDocDetailSuccess,
  getHtmlDocDetailError,

  getContentLoading,
  getContentSuccess,
  getContentError,

  editMyPrayerLoading,
  editMyPrayerSuccess,
  editMyPrayerError,

  deleteMyPrayerLoading,
  deleteMyPrayerSuccess,
  deleteMyPrayerError,

  deleteMyPrayerLoading1,
  deleteMyPrayerSuccess1,
  deleteMyPrayerError1,

  reportCommentToPrayerLoading,
  reportCommentToPrayerSuccess,
  reportCommentToPrayerError,

  reportCommentToPrayerLoading1,
  reportCommentToPrayerSuccess1,
  reportCommentToPrayerError1,

  logoutLoading,
  logoutSuccess,
  logoutError,

  deletePrayerRequestCommentLoading,
  deletePrayerRequestCommentSuccess,
  deletePrayerRequestCommentError,

  deletePrayerRequestCommentLoading1,
  deletePrayerRequestCommentSuccess1,
  deletePrayerRequestCommentError1,

  deleteMyPrayerRequestCommentLoading2,
  deleteMyPrayerRequestCommentSuccess2,
  deleteMyPrayerRequestCommentError2,

  editPrayerRequestCommentLoading,
  editPrayerRequestCommentSuccess,
  editPrayerRequestCommentError,

  deleteAccountLoading,
  deleteAccountSuccess,
  deleteAccountError,

  deleteDevotionalCommentLoading,
  deleteDevotionalCommentSuccess,
  deleteDevotionalCommentError,

  editDevotionalCommentLoading,
  editDevotionalCommentSuccess,
  editDevotionalCommentError,

  addPrayerBookmarkLoading,
  addPrayerBookmarkSuccess,
  addPrayerBookmarkError,

  getNotificationLoading,
  getNotificationSuccess,
  getNotificationError,

  deleteDevotionLoading,
  deleteDevotionSuccess,
  deleteDevotionError,

  editDevotionLoading,
  editDevotionSuccess,
  editDevotionError,

  getSupportLoading,
  getSupportSuccess,
  getSupportError,

  getSupportURLLoading,
  getSupportURLSuccess,
  getSupportURLError,

  getHomeScreenBannerLoading,
  getHomeScreenBannerSuccess,
  getHomeScreenBannerError,
}


class LiveLikeIronMenState extends Equatable {
  final LiveLikeIronMenStatus status;
  final ResponseData? responseData;
  final ErrorData? errorData;
  final String? error;

  const LiveLikeIronMenState({
    this.status = LiveLikeIronMenStatus.initial,
    this.responseData,
    this.errorData,
    this.error,

  });

  @override
  List<Object?> get props => [
    status,
    responseData,
    errorData,
    error,

  ];

  LiveLikeIronMenState copyWith({
    LiveLikeIronMenStatus? status,
    ResponseData? responseData,
    ErrorData? errorData,
    String? error,
    String? message,
  }) {
    return LiveLikeIronMenState(
      status: status ?? this.status,
      responseData: responseData ?? this.responseData,
      errorData: errorData ?? this.errorData,
      error: error ?? this.error,
    );
  }
}


