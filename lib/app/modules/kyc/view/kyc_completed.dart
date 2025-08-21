import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:vyuvan_microfinance/app/components/utills/networkavailability.dart';
import 'package:vyuvan_microfinance/app/modules/home/view/home_view.dart';

import '../../../components/customeButton.dart';
import '../../../components/values/colors.dart';

class KycCompleted  extends StatelessWidget {
  const KycCompleted({super.key});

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
                const SizedBox(height: 10),
                headBuild(),
                const SizedBox(height: 30),
                Image.asset(
                  "assets/images/check_img.png",
                  height: 250,
                  fit: BoxFit.fitHeight,
                ),
                const SizedBox(height: 30),
                Text(
                  'Successfully Submitted',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
      
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Text(
                    textAlign: TextAlign.center,
                    "Thanks for submitting your document we'll verify it and complete your KYC as soon as possible.",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 30,),
      
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: CustomButton(
                    onPressed: (){
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (context) => HomeView()),
                        (Route<dynamic> route) => false,
                      );
                    },
                    text: 'Back To Home',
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
          Image.asset(
            "assets/icons/back_icon.png",
            height: 25,
            fit: BoxFit.fitHeight,
          ),

          Expanded(
            child: Center(
              child: Text(
                'KYC',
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