import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyuvan_microfinance/app/components/utills/networkavailability.dart';
import 'package:vyuvan_microfinance/app/modules/aadhar_verfication/viewmodel/aadhar_verfication_view_model.dart';
import 'package:vyuvan_microfinance/app/modules/auth/otp/view/otp_view.dart';

import '../../../components/customeButton.dart';
import '../../../components/customtextformfield.dart';
import '../../../components/utills/sign_model.dart';
import '../../../components/utills/user_view_model.dart';
import '../../../components/utills/utils.dart';
import '../../../components/values/colors.dart';

class AadharVerificationView extends StatefulWidget {
  @override
  State<AadharVerificationView> createState() => _AadharVerificationViewState();
}

class _AadharVerificationViewState extends State<AadharVerificationView> {
  final TextEditingController _aadharNumberController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return NoInternetWidget(
      child: SafeArea(
        child: Scaffold(
          body: Consumer<AadharVerficationViewModel>(
            builder: (context, authViewModel, child) {
              return Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [themeColor1, themeColor2],
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(height: 10),
                          headBuild(context),
                          SizedBox(height: 20),
                          cardBuild(context, authViewModel),
                        ],
                      ),
                    ),
                  ),
      
                  // Loader overlay
                  if (_isLoading)
                    Container(
                      width: double.infinity,
                      height: double.infinity,
                      color: Colors.black.withOpacity(0.4),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget headBuild(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              child: Image.asset(
                "assets/icons/back_icon.png",
                height: 25,
                fit: BoxFit.fitHeight,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                'Aadhar Verification',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget cardBuild(BuildContext context, AadharVerficationViewModel authViewMode) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 10),
        Image.asset(
          "assets/images/aadhar_verify_img.png",
          fit: BoxFit.cover,
          height: 250,
        ),
        Padding(
          padding: const EdgeInsets.all(15),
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
                    'Verification',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Aadhar Number',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  CustomTextFormField(
                    textAlign: TextAlign.start,
                    controller: _aadharNumberController,
                    hintText: 'Aadhar Number',
                    backgroundColor: Colors.white,
                    maxLength: 12,
                    textColor: Colors.black,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 30),
                  CustomButton(
                    text: 'Submit',
                    onPressed: () {

                      if (_aadharNumberController.text.isEmpty) {
                        Utils.flushBarErrorMessage('Please enter Aadhar number', context);
                        return;
                      }

                      setState(() {
                        _isLoading = true;
                      });

                      Map data = {
                        "adharnumber": _aadharNumberController.text,
                      };

    Future<SignupModel> getUserData() => UserViewModel().getUser();

    getUserData().then((value) async {
                        var headers = {
                          "token": value.token.toString(),
                        };


    authViewMode.aadharVerficationApi(data,headers, context).then((value){
    setState(() {
    _isLoading = false;
    });
    });
    }).onError((error, stackTrace) {
    debugPrint(error.toString());
    });
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
