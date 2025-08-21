import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyuvan_microfinance/app/components/utills/networkavailability.dart';
import 'package:vyuvan_microfinance/app/modules/personal_Loan/viewmodel/personal_view_model.dart';

import '../../../components/utills/sign_model.dart';
import '../../../components/utills/user_view_model.dart';
import '../../../components/values/colors.dart';

class PersonalLoanApplyForm extends StatefulWidget {
  final String? loanId;
  const PersonalLoanApplyForm({this.loanId});

  @override
  State<PersonalLoanApplyForm> createState() => _PersonalLoanApplyFormState();
}

class _PersonalLoanApplyFormState extends State<PersonalLoanApplyForm> {
  @override
  void initState() {
    super.initState();
    loanDetailsApi();
  }

  Future<void> loanDetailsApi() async {
    final authViewModel = Provider.of<PersonalViewModel>(context, listen: false);
    Future<SignupModel> getUserData() => UserViewModel().getUser();

    getUserData().then((value) async {
      var headers = {
        "token": value.token.toString(),
      };

      authViewModel.loanDetailsApi(widget.loanId.toString(), headers, context).then((value) {}).onError((error, stackTrace) {
        debugPrint(error.toString());
      });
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
            child: Consumer<PersonalViewModel>(
              builder: (context, personalViewModel, child) {
                return SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10),
                        headBuild(context),
                        SizedBox(height: 10),
                        buildCard(
                          title: "Personal Detail",
                          children: [
                            detailRow("Loan Amount", "${personalViewModel.loanDetailsResponse?.item?.loanAmount ?? "-"}"),
                            detailRow("Processing Fees", "${personalViewModel.loanDetailsResponse?.item?.processingFees ?? "-"}"),
                            detailRow("EMI Amount", "${personalViewModel.loanDetailsResponse?.item?.emis ?? "-"}"),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: Divider(height: 0.1, color: Colors.white),
                            ),
                            detailRow("Total", "${personalViewModel.loanDetailsResponse?.item?.totalAmount ?? "-"}"),
                            detailRow("Loan Term", "${personalViewModel.loanDetailsResponse?.item?.durationValue ?? ""}${personalViewModel.loanDetailsResponse?.item?.frequency ?? ""}"),
                            detailRow("Total EMI", "${personalViewModel.loanDetailsResponse?.item?.totalInterest ?? "-"}"),
                            detailRow("Instalment Date", "${personalViewModel.loanDetailsResponse?.item?.emiStartDate ?? "-"}"),
                            detailRow("Frequency", "${personalViewModel.loanDetailsResponse?.item?.frequency ?? "-"}"),
                          ],
                        ),
                        buildInstallmentCard(),
                      ],
                    ),
                  ),
                );
              },
            ),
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
          SizedBox(width: 5),
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Image.asset(
              "assets/icons/back_icon.png",
              height: 25,
              fit: BoxFit.fitHeight,
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                'Loan Details',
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

  Widget detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: const TextStyle(color: Colors.white70),
            ),
          ),
          Expanded(
            flex: 6,
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w900,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget buildCard({required String title, required List<Widget> children}) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Card(
        color: cardSecColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              sectionTitle(title),
              Divider(height: 0.1, color: Colors.white),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInstallmentCard() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        color: cardSecColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              sectionTitle("Installments"),
              Divider(height: 0.2, color: Colors.white),
              Consumer<PersonalViewModel>(builder: (context, personalViewModel, child) {
                final installmentList = personalViewModel.loanDetailsResponse?.item?.installments ?? [];
                return ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: installmentList.length,
                  itemBuilder: (BuildContext context, int index) {
                    final installment = installmentList[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Installment ${installment.emiNumber}", style: TextStyle(color: Colors.white70)),
                              Text("${installment.status}", style: TextStyle(color: Colors.white)),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("${installment.amount}",
                                  style: TextStyle(color: Colors.white70, fontSize: 18, fontWeight: FontWeight.bold)),
                              Text("${installment.dueDate}", style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
