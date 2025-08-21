import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyuvan_microfinance/app/components/utills/networkavailability.dart';

import 'package:vyuvan_microfinance/app/modules/auth/signup/view/sign_up_view.dart';

import '../../../../components/customText.dart';
import '../../../../components/customeButton.dart';
import '../../../../components/customtextformfield.dart';
import '../../../../components/utills/utils.dart';
import '../../../../components/values/colors.dart';
import '../../../../components/values/strings.dart';
import '../viewmodel/login_view_model.dart';

class LoginView extends StatefulWidget {
  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  ValueNotifier<bool> _obsecurePassword = ValueNotifier<bool>(true);
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NoInternetWidget(
      child: SafeArea(
        child: Scaffold(
          body: Stack(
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
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 16),
                      // Text(
                      //   'Log In',
                      //   style: TextStyle(
                      //     fontSize: 16,
                      //     fontWeight: FontWeight.w500,
                      //     color: Colors.white,
                      //   ),
                      // ),
                      SizedBox(
                        height: 50,
                        child: Image.asset(
                          "assets/images/vyuvan_logo.png",
                          fit: BoxFit.contain,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: cardBuild(context),
                      ),
                    ],
                  ),
                ),
              ),
              if (_isLoading)
                Container(
                  color: Colors.black.withOpacity(0.5),
                  child: const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                )
            ],
          ),
        ),
      ),
    );
  }

  Widget cardBuild(BuildContext context) {
    final authViewMode = Provider.of<LoginViewModel>(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 10),
        Image.asset(
          "assets/images/login_img.png",
          fit: BoxFit.contain,
          height: 250,
        ),
        Card(
          color: cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const Text(
                  'Welcome!',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const Text(
                  'Please enter your registered phone \n number to login your account',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Mobile Number/Email',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
                CustomTextFormField(
                  textAlign: TextAlign.start,
                  controller: _phoneController,
                  hintText: 'Mobile/Email',
                  backgroundColor: Colors.white,
                  textColor: Colors.black,
                  keyboardType: TextInputType.text,
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Password',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
                ValueListenableBuilder(
                  valueListenable: _obsecurePassword,
                  builder: (context, value, child) {
                    return CustomTextFormField(
                      textAlign: TextAlign.start,
                      controller: _passwordController,
                      hintText: 'Password',
                      backgroundColor: Colors.white,
                      textColor: Colors.black,
                      obscureText: value,
                      suffixIcon: InkWell(
                        onTap: () {
                          _obsecurePassword.value = !_obsecurePassword.value;
                        },
                        child: Icon(
                          value
                              ? Icons.visibility_off_outlined
                              : Icons.visibility,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                CustomButton(
                  text: 'Submit',
                  onPressed: () {
                    String phone = _phoneController.text.trim();
                    String password = _passwordController.text.trim();

                    if (phone.isEmpty) {
                      Utils.flushBarErrorMessage('Please enter mobile or email', context);
                      return;
                    }

                    if (password.isEmpty) {
                      Utils.flushBarErrorMessage('Please enter password', context);
                      return;
                    }

                    Map data = {
                      "identifier": phone,
                      "password": password
                    };

                    setState(() {
                      _isLoading = true;
                    });

                    authViewMode.loginApi(data, context).then((value) {
                      setState(() {
                        _isLoading = false;
                      });
                    });
                  },
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'New user?',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SignUpView()),
                        );
                      },
                      child: const Text(
                        ' Register here',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
