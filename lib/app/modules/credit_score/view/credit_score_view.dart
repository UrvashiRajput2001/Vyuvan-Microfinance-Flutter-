import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:vyuvan_microfinance/app/components/utills/networkavailability.dart';
import 'package:vyuvan_microfinance/app/modules/aadhar_verfication/view/aadhar_verfication_view.dart';
import 'package:vyuvan_microfinance/app/modules/personal_Loan/view/personal_loan_view.dart';

import '../../../components/values/colors.dart';
import '../../kyc/viewmodel/kyc_view_model.dart';

class CreditScoreView extends StatelessWidget {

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
                    SizedBox(height: 10,),
                    headBuild(context),
                    SizedBox(height: 20,),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Card(
                        color: cardSecColor,
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: SizedBox(
                            width: 350,
                            height: 350,
                            child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CircularPercentIndicator(
                                radius: 120,
                                lineWidth: 25,
                                percent: 1,
                                backgroundColor: Colors.transparent,
                                circularStrokeCap: CircularStrokeCap.butt,
                                linearGradient: const LinearGradient(
                                  colors: [
                                    Colors.green,
                                    Colors.yellow,
                                    Colors.orange,
                                    Colors.red,
                                  ],
                                  stops: [0.0, 0.4, 0.7, 1.0],
                                ),
                              ),
      
                              // Center text & button
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    'Check Your Cibil Score',
                                    style: TextStyle(color: Colors.white, fontSize: 16 , fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 5),
                                  const Text(
                                    'On One Click',
                                    style: TextStyle(color: Colors.white, fontSize: 16 , fontWeight: FontWeight.bold)
                                  ),
                                  const SizedBox(height: 20),
                                  Consumer<KycViewModel>(
                                      builder : (context, viewModel, child )   {
                                        return  ElevatedButton(
                                        onPressed: () {
                                          final userData = viewModel.UserDataResponse;
                                          if (userData?.item?.aadharNumber?.isEmpty ?? true) {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      AadharVerificationView()),
                                            );
                                          } else {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      PersonalLoanView()),
                                            );
      
                                          }
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color(
                                              0xFF948989),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                                30),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 12, horizontal: 24),
                                        ),
                                        child: const Text('Check',
                                            style: TextStyle(
                                                color: Colors.white)),
                                      );}
                                  ),
                                ],
                              ),
      
                              // Labels positioned around the ring
                              Positioned(
                                top: 50,
                                left: 10,
                                child: Transform.rotate(
                                  angle: 0.30, // Adjusted to curve nicely
                                  child: const Text(
                                    'Excellent',
                                    style: TextStyle(
                                      color: Colors.white,
                                        fontWeight:  FontWeight.bold ,fontSize: 14
                                    ),
                                  ),
                                ),
                              ),
      
                              Positioned(
                                top: 50,
                                right: 10,
                                child: Transform.rotate(
                                  angle: -0.50,
                                  child: const Text('Low',
                                      style: TextStyle(color: Colors.white, fontWeight:  FontWeight.bold ,fontSize: 14)),
                                ),
                              ),
                              Positioned(
                                bottom: 60,
                                left: 25,
                                child: Transform.rotate(
                                  angle: -0.6,
                                  child: const Text('Fair',
                                      style: TextStyle(color: Colors.white, fontWeight:  FontWeight.bold ,fontSize: 14)),
                                ),
                              ),
                              Positioned(
                                bottom: 60,
                                right: 25,
                                child: Transform.rotate(
                                  angle: 0.6,
                                  child: const Text('Good',
                                      style: TextStyle(color: Colors.white,fontWeight:  FontWeight.bold ,fontSize: 14)),
                                ),
                              ),
                            ],
                          ),
                          ),
                        ),
                      ),
                    ),
                  ],
                )
      
            )
        ),
      ),
    );
  }

  Widget headBuild(BuildContext  context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10,10,10, 10),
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
                'Credit Score',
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




