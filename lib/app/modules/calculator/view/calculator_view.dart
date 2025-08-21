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

class CalculatorView extends StatefulWidget{
  @override
  State<CalculatorView> createState() => _CalculatorViewState();
}

class _CalculatorViewState extends State<CalculatorView> {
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
    double time = double.tryParse(_timeController.text) ?? 0.0;

    setState(() {
      _simpleInterest = (principal * rate * time) / 100;
      _totalAmount = principal + _simpleInterest;
      _monthlyEMI = _totalAmount / (time * 12); // Assuming time is in years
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
                'Calculator',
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
                Text(
                  '15% Rate of Interest is applicable on your profile.',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600
                  ),
                ),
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
                        hintText: '10000',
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
                            'Loan Duration',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Duration must be in between 1 Month to 5 Year',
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
                    thumbColor: Colors.white, // Change the circle (thumb) color
                    activeTrackColor: greencolor, // Change the active track color
                    inactiveTrackColor: greencolor, // Change the inactive track color
                    overlayColor: Colors.red.withOpacity(0.2), // Change the overlay color when thumb is pressed
                  ),
                  child: Slider(
                    value: _currentValue2,
                    min: 1,
                    max: 64,
                    divisions: 60,

                    onChanged: (value) {
                      setState(() {
                        _currentValue2 = value;
                        _timeController.text = value.toStringAsFixed(0); // Update the second field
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
                      flex: 2, // Allocate space for the text field
                      child: CustomTextFormField(
                        textAlign: TextAlign.end,

                        controller: _rateController,
                        hintText: '8',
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
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    '₹${_monthlyEMI.toStringAsFixed(2)}',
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
                      'Rate of Interest',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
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
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    '₹${_currentValue.toStringAsFixed(0)}',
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
                      'Total Interest',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    '₹${_simpleInterest.toStringAsFixed(2)}',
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
                      'Total Amount (Exclude GST)',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    '₹${_totalAmount.toStringAsFixed(2)}',
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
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