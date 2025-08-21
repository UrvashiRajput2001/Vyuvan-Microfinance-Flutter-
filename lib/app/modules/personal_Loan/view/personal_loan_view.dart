import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyuvan_microfinance/app/components/utills/networkavailability.dart';
import 'package:vyuvan_microfinance/app/modules/personal_Loan/viewmodel/personal_view_model.dart';

import '../../../components/customeButton.dart';
import '../../../components/customtextformfield.dart';
import '../../../components/utills/sign_model.dart';
import '../../../components/utills/user_view_model.dart';
import '../../../components/values/colors.dart';

class PersonalLoanView extends StatefulWidget{
  @override
  State<PersonalLoanView> createState() => _PersonalLoanViewState();
}

class _PersonalLoanViewState extends State<PersonalLoanView> {
  final TextEditingController _principalController = TextEditingController();
  final TextEditingController _rateController = TextEditingController();

  final TextEditingController _timeController = TextEditingController();


  double _currentValue = 1000;
  double _currentValue2 = 1;
  double _currentValue3 = 8;
  double _simpleInterest = 0.0;
  double _totalAmount = 0.0;
  double _monthlyEMI = 0.0;
  String _selectedValue = 'Monthly'; // Default selected

  final List<String> _options = ['Monthly', 'Weekly', 'Daily'];


  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    _principalController.text = _currentValue.toString();
    _rateController.text = _currentValue3.toString();
    _timeController.text = _currentValue2.toString();

    // Add listeners for manual input handling
    _principalController.addListener(_manualInputHandler);
    _rateController.addListener(_manualInputHandler);
    _timeController.addListener(_manualInputHandler);

    _calculateSimpleInterest(); // Initial calculation
  }

  void _manualInputHandler() {
    setState(() {
      double principal = double.tryParse(_principalController.text) ?? _currentValue;
      double rate = double.tryParse(_rateController.text) ?? _currentValue3;
      double time = double.tryParse(_timeController.text) ?? _currentValue2;

      _currentValue = principal.clamp(1000, 500000);
      _currentValue3 = rate.clamp(8, 24);
      _currentValue2 = time.clamp(1, 64);
    });

    _calculateSimpleInterest();
  }

  void _calculateSimpleInterest() {
    double principal = double.tryParse(_principalController.text) ?? 0.0;
    double rate = double.tryParse(_rateController.text) ?? 0.0;
    double duration = double.tryParse(_timeController.text) ?? 0.0;

    double timeInYears;
    if (_selectedValue == 'Monthly') {
      timeInYears = duration / 12;
    } else if (_selectedValue == 'Weekly') {
      timeInYears = duration / 52;
    } else {
      timeInYears = duration / 365;
    }

    setState(() {
      _simpleInterest = (principal * rate * timeInYears) / 100;
      _totalAmount = principal + _simpleInterest;
      _monthlyEMI = _totalAmount / (timeInYears * 12);
    });
  }


  Future<void> applyPersonalLoan() async {
      final authViewModel = Provider.of<PersonalViewModel>(context, listen: false);
      // <-- clear old data

      Future<SignupModel> getUserData() => UserViewModel().getUser();

      getUserData().then((value) async {
        var headers = {
          "token": value.token.toString(),
        };
        // Map data = {
        //   "loanAmount": _principalController.text.trim(),
        //   "durationValue": _timeController.text.trim(),
        //   "frequency" : _selectedValue,
        // };

        final loanAmount = double.tryParse(_principalController.text.trim()) ?? 0.0;
        final duration = double.tryParse(_timeController.text.trim()) ?? 0.0;

        final data = {
          "loanAmount": loanAmount,
          "durationValue": duration,
          "frequency": _selectedValue,
        };

        print("Data to send: $data");

        setState(() {
          _isLoading = true;
        });





        authViewModel.applyPersonalLoan(data,headers, context).then((value){
          setState(() {
            _isLoading = false;
          });
        });
      }).onError((error, stackTrace) {
        debugPrint(error.toString());
      });


  }

  @override
  Widget build(BuildContext context) {
    return NoInternetWidget(
      child: SafeArea(
        child: Scaffold(
          body: Container(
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
                // Wrap the scrollable content in Expanded
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(
                          height: 10,
                        ),
                        headBuild(),
                        topCard(),
                        detailsCard(),
                      ],
                    ),
                  ),
                ),
                // Keep the button at the bottom
                Padding(
                  padding: const EdgeInsets.fromLTRB(10,0,10,20),
                  child: CustomButton(
                    text: 'Apply for Loan',
                    onPressed: () {
                      applyPersonalLoan();
                      },
                  ),
                ),
              ],
            ),
          ),
        ),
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
                'Personal Loan',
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

  Widget topCard() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: double.infinity,
        child: Card(
          color: cardSecColor,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 10),
                // Text(
                //   '15% Rate of Interest is applicable on your profile.',
                //   style: TextStyle(
                //     color: Colors.white,
                //     fontSize: 16,
                //     fontWeight: FontWeight.w600
                //   ),
                // ),
                SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 4, // Adjust flex to balance space allocation
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Loan Amount',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Amount must be in between ₹1,000 to ₹50,00,000',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 5), // Add spacing between text and input
                    Expanded(
                      flex: 2, // Allocate space for the text field
                      child: CustomTextFormField(
                        textAlign: TextAlign.end,

                        controller: _principalController,
                        hintText: '₹10000',
                        backgroundColor: Colors.white,
                        textColor: Colors.black,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    thumbColor: Colors.white, // Change the circle (thumb) color
                    activeTrackColor: greencolor, // Change the active track color
                    inactiveTrackColor: greencolor, // Change the inactive track color
                    overlayColor: Colors.red.withOpacity(0.2), // Change the overlay color when thumb is pressed
                  ),
                  child: Slider(
                    value: _currentValue,
                    min: 1000,
                    max: 500000,
                    divisions: 250,

                    onChanged: (value) {
                      setState(() {
                        _currentValue = value;
                        _principalController.text = value.toStringAsFixed(0); // Update the first field
                      });
                    },
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,


                  children: [
                    Expanded(
                      flex: 4, // Adjust flex to balance space allocation
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Duration Value',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Duration value must be in between Daily to Monthly',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 5), // Add spacing between text and input
                    Expanded(
                      flex: 2,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            isExpanded: true, // Important!
                            value: _selectedValue,
                            icon: Icon(Icons.arrow_drop_down),
                            style: TextStyle(color: Colors.black, fontSize: 16),
                            onChanged: (String? newValue) {
                              setState(() {
                                _selectedValue = newValue!;
                              });
                            },
                            items: _options.map<DropdownMenuItem<String>>((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ),


                  ],
                ),
                SizedBox(height: 10,),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,


                  children: [
                    Expanded(
                      flex: 4, // Adjust flex to balance space allocation
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Loan Duration',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                            Text(
                              _selectedValue == 'Monthly'
                                  ? 'Duration must be in between 1 to 60 months'
                                  : _selectedValue == 'Weekly'
                                  ? 'Duration must be in between 1 to 260 weeks'
                                  : 'Duration must be in between 1 to 1825 days',

                              style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 5), // Add spacing between text and input
                    Expanded(
                      flex: 2, // Allocate space for the text field
                      child: CustomTextFormField(
                        textAlign: TextAlign.end,

                        controller: _timeController,
                        hintText: '1',
                        backgroundColor: Colors.white,
                        textColor: Colors.black,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
               SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    thumbColor: Colors.white,
                    activeTrackColor: greencolor,
                    inactiveTrackColor: greencolor,
                    overlayColor: Colors.red.withOpacity(0.2),
                  ),
                  child: Slider(
                    value: _currentValue2,
                    min: 1,
                    max: _selectedValue == 'Monthly'
                        ? 60
                        : _selectedValue == 'Weekly'
                        ? 260
                        : 1825,
                    divisions: _selectedValue == 'Monthly'
                        ? 59
                        : _selectedValue == 'Weekly'
                        ? 259
                        : 1824,
                    label: _selectedValue == 'Monthly'
                        ? '${_currentValue2.toInt()} month(s)'
                        : _selectedValue == 'Weekly'
                        ? '${_currentValue2.toInt()} week(s)'
                        : '${_currentValue2.toInt()} day(s)',
                    onChanged: (value) {
                      setState(() {
                        _currentValue2 = value;
                        _timeController.text = value.toInt().toString();
                        _calculateSimpleInterest();
                      });
                    },
                  ),
                ),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,


                  children: [
                    Expanded(
                      flex: 3, // Adjust flex to balance space allocation
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Rate of Interest',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Interest must be in between 8% to 24%',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 5), // Add spacing between text and input
                    Expanded(
                      flex: 3, // Allocate space for the text field
                      child: CustomTextFormField(
                        textAlign: TextAlign.end,

                        controller: _rateController,
                        hintText: '8%',
                        backgroundColor: Colors.white,
                        textColor: Colors.black,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    thumbColor: Colors.white, // Change the circle (thumb) color
                    activeTrackColor: greencolor, // Change the active track color
                    inactiveTrackColor: greencolor, // Change the inactive track color
                  ),
                  child: Slider(
                    value: _currentValue3,
                    min: 8,
                    max: 24,
                    divisions: 150,
                    onChanged: (value) {
                      setState(() {
                        _currentValue3 = value;
                        _rateController.text = value.toStringAsFixed(0); // Update the third field
                      });
                    },
                  ),
                ),

                SizedBox(height: 5), // A
              ],
            ),
          ),
        ),
      ),
    );
  }


  Widget detailsCard() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        color: cardSecColor,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Monthly EMI',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    '₹${_monthlyEMI.toStringAsFixed(2)}',
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Rate of Interest',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    '${_currentValue3.toStringAsFixed(0)}%',
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Loan Amount',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    '₹${_currentValue.toStringAsFixed(0)}',
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Total Interest',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    '₹${_simpleInterest.toStringAsFixed(2)}',
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Total Amount',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    '₹${_totalAmount.toStringAsFixed(2)}',
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }



  @override
  void dispose() {
    _principalController.dispose();
    super.dispose();
  }
}