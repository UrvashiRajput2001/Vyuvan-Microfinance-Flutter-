import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../components/customeButton.dart';
import '../../../components/customtextformfield.dart';
import '../../../components/values/colors.dart';

class SupportAndTicketView extends StatefulWidget{
  @override
  State<SupportAndTicketView> createState() => _SupportAndTicketViewState();
}

class _SupportAndTicketViewState extends State<SupportAndTicketView> {
  final TextEditingController _subjectController = TextEditingController();

  final TextEditingController _descriptionController = TextEditingController();

  final TextEditingController _attachmentsController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _subjectController.dispose();
    _descriptionController.dispose();
    _attachmentsController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
   return SafeArea(
     child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.blue, Colors.lightBlueAccent],
            ),
          ),
          child: Column(
            children: [
              headBuild(),
              Image.asset(
                "assets/images/aadhar_verify_img.png",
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
                          'Raise a query we will support you at any step.',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 20),

                        labelText('Subject'),
                        CustomTextFormField(
                          textAlign: TextAlign.start,
                          controller: _subjectController,
                          hintText: 'Name',
                          backgroundColor: Colors.white,
                          textColor: Colors.black,
                          keyboardType: TextInputType.text,
                        ),

                        labelText('Description'),
                        CustomTextFormField(
                          textAlign: TextAlign.start,
                          controller: _subjectController,
                          hintText: 'Description',
                          backgroundColor: Colors.white,
                          textColor: Colors.black,
                          keyboardType: TextInputType.text,
                        ),

                        labelText('Attachments'),
                        CustomTextFormField(
                          textAlign: TextAlign.start,
                          controller: _attachmentsController,
                          hintText: 'Attachments',
                          backgroundColor: Colors.white,
                          textColor: Colors.black,
                          keyboardType: TextInputType.text,
                        ),


                        const SizedBox(height: 30),
                        CustomButton(
                          text: 'Submit',
                          onPressed: () {
                          },
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),


            ],
          ),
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
                'Support/Ticket',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Image.asset(
            "assets/icons/loan_history_icon.png",
            height: 25,
            fit: BoxFit.fitHeight,
          ),
        ],
      ),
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
}