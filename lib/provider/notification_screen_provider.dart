
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path_provider/path_provider.dart';
class NotificationScreenProvider with ChangeNotifier {
  bool _loading = false;

  int limit = 20;

  int page = 1;

  bool get loading => _loading;

  bool _hasMore = true;

  bool get hasMore => _hasMore;



  void setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  void setHasMore(bool value) {
    _hasMore = value;
    notifyListeners();
  }


  bool _notificationStatus = false;

  bool get notificationStatus => _notificationStatus;

  setNotificationStatus(bool value) {
    _notificationStatus = value;
    notifyListeners();
  }

}


  ///

  ///read notification response data


