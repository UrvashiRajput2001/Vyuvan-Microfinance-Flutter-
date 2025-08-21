import 'package:flutter/material.dart';
import 'package:vyuvan_microfinance/app/components/utills/networkavailability.dart';

import '../../../components/values/colors.dart';

class LoanTransactionView extends StatelessWidget {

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
              Expanded(
                child: Center(
                child: Text(
                "No data available",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                        ),
              )
                ],
              )
      
          )
        ),
      ),
    );
  }

  Widget headBuild(BuildContext context) {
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
                'Loan Transaction',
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