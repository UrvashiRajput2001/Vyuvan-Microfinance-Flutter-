import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyuvan_microfinance/app/components/utills/networkavailability.dart';
import 'package:vyuvan_microfinance/app/components/values/strings.dart';
import 'package:vyuvan_microfinance/app/modules/auth/otp/view/otp_view.dart';
import '../../../../components/customText.dart';
import '../../../../components/customeButton.dart';
import '../../../../components/customtextformfield.dart';
import '../../../../components/utills/utils.dart';
import '../../../../components/values/colors.dart';
import '../../login/view/login_view.dart';
import '../viewmodel/sign_up_view_model.dart';

class SignUpView extends StatefulWidget {
  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  ValueNotifier<bool> _obsecurePassword = ValueNotifier<bool>(true);

  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _passwordController.dispose();
    _nameController.dispose();
    _addressController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _obsecurePassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NoInternetWidget(
      child: SafeArea(
        child: Scaffold(
          body: Stack(children: [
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
                    headBuild(),
                    cardBuild(context),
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
          ]),
        ),
      ),
    );
  }

  Widget headBuild() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 10),
      child: Row(
        children: [
          Image.asset(
            "assets/icons/back_icon.png",
            height: 25,
            fit: BoxFit.fitHeight,
          ),
          Expanded(
            child: Center(
              child: Text(
                'Create New Account',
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

  Widget cardBuild(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          "assets/images/sign_up_img.png",
          fit: BoxFit.fill,
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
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
                    textAlign: TextAlign.start,
                    'Please provide basic details for create account.',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),

                  labelText('Full Name'),
                  CustomTextFormField(
                    textAlign: TextAlign.start,
                    controller: _nameController,
                    hintText: 'Name',
                    backgroundColor: Colors.white,
                    textColor: Colors.black,
                    keyboardType: TextInputType.text,
                  ),

                  labelText('Mobile Number (as per Aadhar)'),
                  CustomTextFormField(
                    textAlign: TextAlign.start,
                    controller: _phoneController,
                    hintText: 'Mobile',
                    backgroundColor: Colors.white,
                    textColor: Colors.black,
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                  ),

                  labelText('Email'),
                  CustomTextFormField(
                    textAlign: TextAlign.start,
                    controller: _emailController,
                    hintText: 'Email',
                    backgroundColor: Colors.white,
                    textColor: Colors.black,
                    keyboardType: TextInputType.emailAddress,
                  ),

                  labelText('Password'),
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
                            value ? Icons.visibility_off_outlined : Icons.visibility,
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 30),
                  CustomButton(
                    text: 'Submit',
                    onPressed: () {
                      signUpApi(context);
                    },
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have account?',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => LoginView()),
                          );
                        },
                        child: const Text(
                          ' Log In',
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
        ),
      ],
    );
  }

  Widget labelText(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(top: 10.0),
        child: Text(
          text,
          style: TextStyle(color: Colors.white, fontSize: 14),
        ),
      ),
    );
  }

  Future<void> signUpApi(BuildContext context) async {
    final authViewMode = Provider.of<SignUpViewModel>(context, listen: false);

    if (_nameController.text.trim().isEmpty) {
      Utils.flushBarErrorMessage('Please enter full name', context);
      return;
    }

    if (_phoneController.text.trim().isEmpty) {
      Utils.flushBarErrorMessage('Please enter mobile number', context);
      return;
    }

    if (_phoneController.text.trim().length != 10) {
      Utils.flushBarErrorMessage('Mobile number must be 10 digits', context);
      return;
    }

    if (_emailController.text.trim().isEmpty) {
      Utils.flushBarErrorMessage('Please enter email', context);
      return;
    }

    if (!RegExp(r'\S+@\S+\.\S+').hasMatch(_emailController.text.trim())) {
      Utils.flushBarErrorMessage('Please enter a valid email address', context);
      return;
    }

    if (_passwordController.text.trim().isEmpty) {
      Utils.flushBarErrorMessage('Please enter password', context);
      return;
    }

    if (_passwordController.text.trim().length < 6) {
      Utils.flushBarErrorMessage('Password must be at least 6 characters', context);
      return;
    }

    Map data = {
      "name": _nameController.text.trim(),
      "email": _emailController.text.trim(),
      "phone": _phoneController.text.trim(),
      "password": _passwordController.text.trim(),
    };

    setState(() {
      _isLoading = true;
    });

    authViewMode
        .signUpApi(
      data,
      _nameController.text.trim(),
      _phoneController.text.trim(),
      _emailController.text.trim(),
      _passwordController.text.trim(),
      context,
    )
        .then((value) {
      setState(() {
        _isLoading = false;
      });
    });
  }
}
