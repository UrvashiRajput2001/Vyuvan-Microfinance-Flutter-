import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../../components/utills/user_view_model.dart';
import '../../../../components/utills/utils.dart';
import '../../../home/view/home_view.dart';
import '../respository/otp_respository.dart';

class OtpViewModel with ChangeNotifier {
  final _myRepo = OTPRespository();

  bool _loading = false;
  bool get loading => _loading;

  bool _signUpLoading = false;
  bool get signUpLoading => _signUpLoading;

  bool _isOtpLoading = false;
  bool get isOtpLoading => _isOtpLoading;

  void setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  void setSignUpLoading(bool value) {
    _signUpLoading = value;
    notifyListeners();
  }

  void setOtpLoading(bool value) {
    _isOtpLoading = value;
    notifyListeners(); // ✅ Added notifyListeners here
  }

  Future<void> otpApi(dynamic data, BuildContext context) async {
    try {
      setOtpLoading(true); // Start loading indicator

      final dynamic response = await _myRepo.otpApi(data);

      if (kDebugMode) {
        print("otpApi response: $response");
      }

      if (response['status'] == true) {
        setOtpLoading(false);

        // ✅ SAFELY access 'item' and 'token'
        final item = response['item'];
        if (item != null && item['token'] != null) {
          final token = item['token'].toString();

          Fluttertoast.showToast(
            msg: response['message'] ?? 'User verified.',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.black87,
            textColor: Colors.white,
            fontSize: 16.0,
          );

          UserViewModel().saveTokenUser(token);

          // Navigate to HomeView
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => HomeView()),
                (route) => false,
          );
        } else {
          Utils.flushBarErrorMessage("Token not found in response.", context);
        }
      } else {
        setOtpLoading(false);
        Utils.flushBarErrorMessage(response['message'] ?? "Verification failed.", context);
      }
    } catch (error, stackTrace) {
      setOtpLoading(false);

      if (kDebugMode) {
        print("otpApi exception: ${error.toString()}");
        print("STACK TRACE: ${stackTrace.toString()}");
      }

      Utils.flushBarErrorMessage("Something went wrong. Try again.", context);
    }
  }
}
