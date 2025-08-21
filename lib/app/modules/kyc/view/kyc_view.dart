import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as path;
import 'package:provider/provider.dart';
import 'package:vyuvan_microfinance/app/components/customeButton.dart';
import 'package:vyuvan_microfinance/app/components/utills/networkavailability.dart';
import 'package:vyuvan_microfinance/app/components/values/colors.dart';
import 'package:vyuvan_microfinance/app/modules/kyc/viewmodel/kyc_view_model.dart';

import '../../../components/customtextformfield.dart';
import '../../../components/utills/sign_model.dart';
import '../../../components/utills/user_view_model.dart';
import '../../design/UploadBox.dart';



class KYCStepperForm extends StatefulWidget {
  @override
  State<KYCStepperForm> createState() => _KYCStepperFormState();
}

class _KYCStepperFormState extends State<KYCStepperForm> {
  int currentStep = 0;
  final TextEditingController dobController = TextEditingController();
  TextEditingController _nameController = TextEditingController();
  TextEditingController _addressController = TextEditingController();
  TextEditingController _cityController = TextEditingController();
  TextEditingController _stateController = TextEditingController();
  TextEditingController _phoneController = TextEditingController();
  TextEditingController _genderController = TextEditingController();
  TextEditingController _aadharController = TextEditingController();
  TextEditingController _panController = TextEditingController();
  TextEditingController _dobController = TextEditingController();
  TextEditingController _accountNumberController = TextEditingController();
  TextEditingController _ifscCodeController = TextEditingController();
  TextEditingController _bankNameController = TextEditingController();
  TextEditingController _branchNameController = TextEditingController();

  // At the beginning of your State class

  File? _aadhaarFrontImage;
  File? _aadhaarBackImage;
  File? _panCardFile;

  File? _bankStatementFile;
  File? _cancelChequeFile;




  bool _isLoading = false;



  // Forms
  final _formKey1 = GlobalKey<FormState>();
  final _formKey2 = GlobalKey<FormState>();
  final _formKey3 = GlobalKey<FormState>();

  File? selectedFile;
  String? fileName;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _phoneController.dispose();
    _genderController.dispose();
    _aadharController.dispose();
    _panController.dispose();
    _dobController.dispose();
    _accountNumberController.dispose();
    _ifscCodeController.dispose();
    _bankNameController.dispose();
    _branchNameController.dispose();

    super.dispose();
  }

  Future <void> _addApi()async {
    final authViewModel = Provider.of<KycViewModel>(context, listen: false);
    setState(() {
      _isLoading = true;
    });
    Future<SignupModel> getUserData() => UserViewModel().getUser();

    getUserData().then((value) async {
      var headers = {
        "token": value.token.toString(),
      };





      Map<String, String> data = {
        "aadhaarNumber": "${authViewModel.UserDataResponse?.item?.aadharNumber}",
        "panNumber": _panController.text.toString(),
        "accountNumber": _accountNumberController.text.toString(),
        "ifscCode": _ifscCodeController.text.toString(),
        "bankName": _bankNameController.text.toString(),
        "branchName" : _branchNameController.text.toString(),
        "aadhaarFront" : "${_aadhaarFrontImage?.path}",
        "aadhaarBack" : "${_aadhaarBackImage?.path}",
        "panImage" : "${_panCardFile?.path}",
        "statement6Month" : "${_bankStatementFile?.path}",
        "cancelCheque" : "${_cancelChequeFile?.path}",
      };


      print("data : $data");


      authViewModel.addKycApi(data,headers, context).then((value){         
        setState(() {
          _isLoading = false;
        });
      });
    }).onError((error, stackTrace) {
      debugPrint(error.toString());
    });
  }


  Widget _buildStepper() {
    return LayoutBuilder(
      builder: (context, constraints) {
        const int totalSteps = 3;
        const double circleSize = 26;
        const double lineHeight = 4;
        const double lineSpacing = 8;

        double availableWidth = constraints.maxWidth;
        double totalCircleWidth = circleSize * totalSteps;
        double totalLineWidth = availableWidth - totalCircleWidth - (lineSpacing * (totalSteps - 1));
        double lineWidth = totalLineWidth / (totalSteps - 1);

        return Row(
          children: List.generate(totalSteps * 2 - 1, (i) {
            if (i % 2 == 0) {
              // Step circle
              int index = i ~/ 2;
              bool isActive = index == currentStep;
              return Container(
                width: circleSize,
                height: circleSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isActive ? Colors.white : Colors.grey,
                    width: isActive ? 4 : 2,
                  ),
                  color: Colors.grey,
                ),
              );
            } else {
              // Line between steps
              return Container(
                width: lineWidth,
                height: lineHeight,
                color: greencolor,
                margin: EdgeInsets.symmetric(horizontal: lineSpacing / 2),
              );
            }
          }),
        );
      },
    );
  }

  Widget _buildForm1() {
    return Consumer<KycViewModel>(
       builder: (context, kycViewModel, child) {
      return Form(
        key: _formKey1,
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Full Name (Same as Aadhar card)',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
            CustomTextFormField(
              textAlign: TextAlign.start,
              controller: _nameController,
              hintText: "${kycViewModel?.UserDataResponse?.item?.name.toString()}",
              enabled: false,
              backgroundColor: Colors.white,
              textColor: Colors.black,
              keyboardType: TextInputType.text,
            ),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Mobile Number',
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
              enabled: false,
              hintText: "${kycViewModel?.UserDataResponse?.item?.phone.toString()}",
              backgroundColor: Colors.white,
              textColor: Colors.black,
              keyboardType: TextInputType.phone,
            ),
            Row(
                children: [
               Expanded(
                 child: Column(
                   children: [
                     Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Gender',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                                   ),

                     CustomTextFormField(
                       textAlign: TextAlign.start,
                       controller: _genderController,
                       enabled: false,
                       hintText: "${kycViewModel?.UserDataResponse?.item?.gender.toString()}",
                       backgroundColor: Colors.white,
                       textColor: Colors.black,
                       keyboardType: TextInputType.text,
                     ),
                   ],
                 ),
               ),
              SizedBox(width: 10,),

               Expanded(
                 child: Column(
                   children: [
                     Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Date Of Birth',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                                   ),
                     CustomTextFormField(
                       textAlign: TextAlign.start,
                       enabled: false,
                       controller:_dobController ,
                       hintText: "${kycViewModel?.UserDataResponse?.item?.dateOfBirth.toString()}",
                       backgroundColor: Colors.white,
                       textColor: Colors.black,
                       keyboardType: TextInputType.text,
                     ),
                   ],
                 ),
               ),

            ]),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Address',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
            CustomTextFormField(
              textAlign: TextAlign.start,
              controller: _addressController,
              enabled: false,
              hintText: "${kycViewModel?.UserDataResponse?.item?.landmark.toString()}",
              backgroundColor: Colors.white,
              textColor: Colors.black,
              keyboardType: TextInputType.text,
            ),
            Row(children: [
              Expanded(
                child: Column(
                  children: [
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'City',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    CustomTextFormField(
                      textAlign: TextAlign.start,
                      controller: _cityController,
                      enabled: false,
                      hintText: "${kycViewModel?.UserDataResponse?.item?.district.toString()}",
                      backgroundColor: Colors.white,
                      textColor: Colors.black,
                      keyboardType: TextInputType.text,
                    ),
                  ],
                ),
              ),

              SizedBox(width: 10,),


              Expanded(
                child: Column(
                  children: [
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'State',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    CustomTextFormField(
                      textAlign: TextAlign.start,
                      controller: _stateController,
                      enabled: false,
                      hintText: "${kycViewModel?.UserDataResponse?.item?.state.toString()}",
                      backgroundColor: Colors.white,
                      textColor: Colors.black,
                      keyboardType: TextInputType.text,
                    ),
                  ],
                ),
              ),

            ]),
          ],
        ),
      );
    });
  }

  Widget _buildForm2() {
    return Form(
      key: _formKey2,
      child: Consumer<KycViewModel>(
        builder: (context,viewModel,child){
        return Column(
          children: [
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Adhar Number',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
            CustomTextFormField(
              textAlign: TextAlign.start,
              controller: _aadharController,
              maxLength: 12,
              hintText:
                  "${viewModel.UserDataResponse?.item?.aadharNumber.toString()}",
              enabled: false,
              backgroundColor: Colors.white,
              textColor: Colors.black,
              keyboardType: TextInputType.text,
            ),
            Row(
              children: [
                Expanded(
                  child: UploadBox(
                    title: "Upload Front Side of Adhar Card*",
                    onFileSelected: (file) {
                      setState(() {
                        _aadhaarFrontImage = file;
                      });
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ShowFilePage(file: file),
                        ),
                      );
                    },

                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: UploadBox(
                    title: "Upload Back Side of Adhar Card*",
                    onFileSelected: (file) {
                      setState(() {
                        _aadhaarBackImage = file;
                      });
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ShowFilePage(file: file),
                        ),
                      );
                    },

                  ),
                ),
              ],
            ),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Pan Number',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
            CustomTextFormField(
              textAlign: TextAlign.start,
              controller: _panController,
              maxLength: 10,
              hintText:
              "Pan Number",
              enabled: true,
              backgroundColor: Colors.white,
              textColor: Colors.black,
              keyboardType: TextInputType.text,
            ),

            UploadBox(
              title: "Upload Pan Card*",
              onFileSelected: (file) {
                setState(() {
                  _panCardFile = file;
                });
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ShowFilePage(file: file),
                  ),
                );
              },

            ),

          ],
        );
      }),
    );
  }

  Widget _buildForm3() {
    return Form(
      key: _formKey3,
      child: Column(
        children: [
          const SizedBox(height: 20),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Account Number',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
          CustomTextFormField(
            textAlign: TextAlign.start,
            controller: _accountNumberController,
            hintText:
            "Account Number",
            enabled: true,
            backgroundColor: Colors.white,
            textColor: Colors.black,
            maxLength: 13,
            keyboardType: TextInputType.number,
          ),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'IFSC Code',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
          CustomTextFormField(
            textAlign: TextAlign.start,
            controller: _ifscCodeController,
            maxLength: 11,
            hintText:
            "IFSC Code",
            enabled: true,
            backgroundColor: Colors.white,
            textColor: Colors.black,
            keyboardType: TextInputType.text,
          ),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Bank Name',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
          CustomTextFormField(
            textAlign: TextAlign.start,
            controller: _bankNameController,
            hintText:
            "Bank Name",
            enabled: true,
            backgroundColor: Colors.white,
            textColor: Colors.black,
            keyboardType: TextInputType.text,
          ),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Branch',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
          CustomTextFormField(
            textAlign: TextAlign.start,
            controller: _branchNameController,
            hintText:
            "Branch",
            enabled: true,
            backgroundColor: Colors.white,
            textColor: Colors.black,
            keyboardType: TextInputType.text,
          ),

          Row(
            children: [
              Expanded(
                child: UploadBox(
                  title: "Upload 6 Month Bank Statement*",
                  onFileSelected: (file) {
                    setState(() {
                      _bankStatementFile = file;
                    });
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ShowFilePage(file: file),
                      ),
                    );
                  },

                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: UploadBox(
                  title: "Upload Cancel Cheque*",
                  onFileSelected: (file) {
                    setState(() {
                      _cancelChequeFile = file;
                    });
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ShowFilePage(file: file),
                      ),
                    );
                  },

                ),
              ),
            ],
          ),



        ],
      ),
    );
  }

  Widget _buildStepForm() {
    switch (currentStep) {
      case 0:
        return _buildForm1();
      case 1:
        return _buildForm2();
      case 2:
        return _buildForm3();
      default:
        return Container();
    }
  }

  bool _validateStepFiles(int step) {
    if (step == 1) {
      if (_aadhaarFrontImage == null ||
          _aadhaarBackImage == null ||
          _panCardFile == null || _panController.text.isEmpty || _panController.text.length != 10) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter fields and upload all required files')),
        );
        return false;
      }
    } else if (step == 2) {
      if (_bankStatementFile == null || _cancelChequeFile == null || _accountNumberController.text.isEmpty || _ifscCodeController.text.isEmpty || _bankNameController.text.isEmpty || _branchNameController.text.isEmpty || _accountNumberController.text.length < 9 || _accountNumberController.text.length > 18 || _ifscCodeController.text.length != 11) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter fields and upload all required files')),
        );
        return false;
      }
    }
    return true;
  }

  Widget _buildStepButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (currentStep > 0)
          Expanded(
            child: CustomButton(
              onPressed: () => setState(() => currentStep--),
              text: 'Back',
            ),
          ),
        const SizedBox(width: 10),
        Expanded(
          child: CustomButton(
            onPressed: () async {
              bool valid = false;

              if (currentStep == 0) {
                valid = _formKey1.currentState!.validate();
              } else if (currentStep == 1) {
                valid = _formKey2.currentState!.validate() && _validateStepFiles(1);
              } else if (currentStep == 2) {
                valid = _formKey3.currentState!.validate() && _validateStepFiles(2);
              }

              if (!valid) return;

              if (currentStep < 2) {
                setState(() => currentStep++);
              } else {
                try {


                 setState(() {
                   _isLoading = true;
                 });

                  await _addApi();

                  setState(() {
                    _isLoading = true;
                  }); // Close loading


                } catch (e) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error: $e')),
                  );
                }
              }
            },
            text: currentStep == 2 ? 'Submit' : 'Next',
          ),
        ),
      ],
    );
  }


  @override
  Widget build(BuildContext context) {
    return NoInternetWidget(
      child: Stack(
        children: [
          Scaffold(
            body: SafeArea(
              child: Container(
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
                      SizedBox(height: 10,),
                      headBuild(),
                      SingleChildScrollView(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header
                            // Stepper
                            _buildStepper(),
                            SizedBox(height: 30),

                            // Dynamic Form
                            _buildStepForm(),
                            SizedBox(height: 30),

                            // Buttons
                            _buildStepButtons(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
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
    );
  }

  Widget headBuild(){
    return Padding(
      padding: const EdgeInsets.fromLTRB(10,10,10, 10),
      child: Row(
        children: [
          SizedBox(width: 5,),
          GestureDetector(
            onTap: (){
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
                'Kyc',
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

}
