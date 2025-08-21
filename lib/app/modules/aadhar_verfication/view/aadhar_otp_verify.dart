import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyuvan_microfinance/app/components/utills/networkavailability.dart';
import 'package:vyuvan_microfinance/app/modules/aadhar_verfication/viewmodel/aadhar_verfication_view_model.dart';
import 'package:vyuvan_microfinance/app/modules/home/view/home_view.dart';

import '../../../components/customeButton.dart';
import '../../../components/utills/sign_model.dart';
import '../../../components/utills/user_view_model.dart';
import '../../../components/values/colors.dart';
import '../../kyc/viewmodel/kyc_view_model.dart';

class AadharOtpVerifyView extends StatefulWidget {

  final String tranId;

  AadharOtpVerifyView({
    required this.tranId,
  });

  @override
  State<AadharOtpVerifyView> createState() => _AadharOtpVerifyViewState();
}

class _AadharOtpVerifyViewState extends State<AadharOtpVerifyView> {
  // Create 6 controllers
  final List<TextEditingController> _controllers =
  List.generate(6, (index) => TextEditingController());
  // Create 6 focus nodes
  final List<FocusNode> _focusNodes =
  List.generate(6, (index) => FocusNode());

  bool _isLoading = false;
  String? _errorMessage;

  Future<void> fetchUserDetails() async {
    final authViewModel = Provider.of<KycViewModel>(context, listen: false);

    final userData = await UserViewModel().getUser();
    final headers = {
      "token": userData.token.toString(),
    };


    await authViewModel.fetchUserDetails(headers, context);

  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }
  @override
  void initState() {
    super.initState();
  }

  void _onOtpChanged(int index, String value) {
    if (value.isNotEmpty && index < _focusNodes.length - 1) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return NoInternetWidget(
      child: SafeArea(
        child: Scaffold(
          body: Stack(
              children: [Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [themeColor1, themeColor2],
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    // const Center(
                    //   child: Text(
                    //     'OTP Verification',
                    //     style: TextStyle(
                    //       fontSize: 18,
                    //       fontWeight: FontWeight.w500,
                    //       color: Colors.white,
                    //     ),
                    //   ),
                    // ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 50,
                      child: Image.asset(
                        "assets/images/vyuvan_logo.png",
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 20),
                    cardBuild(context),
                  ],
                ),
              ),
                if (_isLoading)
                  Container(
                    color: Colors.black.withOpacity(0.5),
                    child: const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    ),
                  )
              ]
          ),
        ),
      ),
    );
  }

  Widget cardBuild(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Card(
        color: cardColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const Text(
                'OTP Verification',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'OTP has been sent to your\n Aadhar Registered Mobile Number',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(6, (index) {
                  return Expanded(
                    child: Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 4), // slight spacing
                      child: TextField(
                        controller: _controllers[index],
                        focusNode: _focusNodes[index],
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        maxLength: 1,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        decoration: InputDecoration(
                          counterText: "",
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(color: Colors.white70, width: 2),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: Colors.white, width: 2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onChanged: (value) => _onOtpChanged(index, value),
                      ),
                    ),
                  );
                }),
              ),

              if (_errorMessage != null) ...[
                const SizedBox(height: 10),
                Text(
                  _errorMessage!,
                  style: const TextStyle(color: Colors.red, fontSize: 14),
                ),
              ],
              const SizedBox(height: 30),
              CustomButton(
                text:'Submit',
                onPressed: () async {
                  final authViewModel = Provider.of<AadharVerficationViewModel>(context, listen: false);
                  String otp = _controllers.map((controller) => controller.text).join();

                  if (otp.length < 6) {
                    setState(() {
                      _errorMessage = "Please enter all 6 digits of the OTP.";
                    });
                    return;
                  }

                  setState(() {
                    _errorMessage = null;
                    _isLoading = true;
                  });

                  Map data = {
                    "otp": otp,

                    "transId": widget.tranId,

                  };

    Future<SignupModel> getUserData() => UserViewModel().getUser();

    getUserData().then((value) async {
                    var headers = {
                      "token": value.token.toString(),
                    };

                    print("Data to send: $data");

                    await authViewModel.aadharOtpVerifyApi(data, headers,context);
                    fetchUserDetails();

                    setState(() {
                      _isLoading = false;
                    });
                  });
                }
                ,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
