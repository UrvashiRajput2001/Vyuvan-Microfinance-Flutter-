import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:vyuvan_microfinance/app/components/utills/networkavailability.dart';
import 'package:vyuvan_microfinance/app/modules/kyc/viewmodel/kyc_view_model.dart';

import '../../../components/values/colors.dart';
import '../../design/UploadBox.dart';

class KycDetailScreen extends StatelessWidget {
  const KycDetailScreen({Key? key}) : super(key: key);

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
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
              textAlign: TextAlign.right, // Aligns to the end
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget fileUploadButton(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.white30),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.black),
      ),
    );
  }

  Widget buildCard({required String title, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sectionTitle(title),
        Card(
          color: cardSecColor,
          margin: const EdgeInsets.symmetric(vertical: 0),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ...children,
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return NoInternetWidget(
      child: Consumer<KycViewModel>(
        builder: (context, kycViewModel, child)  {
      
       return SafeArea(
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
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    headBuild(context),
                    Column(
                      children: [
                        buildCard(
                          title: "Personal Detail",
                          children: [
                            detailRow("Name","${kycViewModel.UserDataResponse?.item?.name.toString()}"),
                            detailRow("Mobile No.", "${kycViewModel.UserDataResponse?.item?.phone.toString()}"),
                            detailRow("Gender", "${kycViewModel.UserDataResponse?.item?.gender.toString()}"),
                            detailRow("Date of Birth", "${kycViewModel.UserDataResponse?.item?.dateOfBirth.toString()}"),
                            detailRow("Address", "${kycViewModel.UserDataResponse?.item?.landmark.toString()}"),
                            detailRow("City", "${kycViewModel.UserDataResponse?.item?.district.toString()}"),
                            detailRow("State", "${kycViewModel.UserDataResponse?.item?.state.toString()}"),
                          ],
                        ),
                        buildCard(
                          title: "Document Detail",
                          children: [
                            detailRow("Aadhar Number", "${kycViewModel.kycUserDataResponse?.items.aadhaarNumber.toString()}"),
                            Row(
                              children: [
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child:
                                        GestureDetector(onTap : () async {
                                          final path = kycViewModel?.kycUserDataResponse?.items?.aadhaarFront;
                                          if (path != null && path.isNotEmpty) {
                                            final file = await downloadFile(path, 'aadharFront.jpg');
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => ShowFilePage(file: file),
                                              ),
                                            );
                                          } else {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(content: Text('File not available')),
                                            );
                                          }
      
                                        },child: fileUploadButton("Front Side of Aadhar")),
                                  ),
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child:
                                        GestureDetector(onTap: () async {
                                          final path = kycViewModel?.kycUserDataResponse?.items?.aadhaarBack;
                                          if (path != null && path.isNotEmpty) {
                                            final file = await downloadFile(path, 'aadhar back');
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => ShowFilePage(file: file),
                                              ),
                                            );
                                          } else {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(content: Text('File not available')),
                                            );
                                          }
      
                                        },child: fileUploadButton("Back Side of Aadhar")),
                                  ),
                                ),
                              ],
                            ),
                            detailRow("Pan Card Number", "${kycViewModel.kycUserDataResponse?.items.panNumber.toString()}"),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Wrap(
                                  spacing: 8,
                                  children: [
                                    GestureDetector(onTap : () async {
              final path = kycViewModel?.kycUserDataResponse?.items?.panImage;
              if (path != null && path.isNotEmpty) {
                final file = await downloadFile(path, 'panCard');
              Navigator.push(
              context,
              MaterialPageRoute(
              builder: (context) => ShowFilePage(file: file),
              ),
              );
              } else {
              ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('File not available')),
              );
              }
      
              },child: fileUploadButton("Front Side of Pancard")),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        buildCard(
                          title: "Bank Detail",
                          children: [
                            detailRow("Account Number", "${kycViewModel.kycUserDataResponse?.items.accountNumber.toString()}"),
                            detailRow("IFSC Code", "${kycViewModel.kycUserDataResponse?.items.ifscCode.toString()}"),
                            detailRow("Bank Name", "${kycViewModel.kycUserDataResponse?.items.bankName.toString()}"),
                            detailRow("Branch", "${kycViewModel.kycUserDataResponse?.items.branchName.toString()}"),
                            Row(
                              children: [
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: GestureDetector(onTap: (){
                                      final path = kycViewModel?.kycUserDataResponse?.items?.statement6Month;
                                      if (path != null && path.isNotEmpty) {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => ShowFilePage(file: File(path)),
                                          ),
                                        );
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text('File not available')),
                                        );
                                      }
      
                                    }, child: fileUploadButton("6 Month Statement")),
                                  ),
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: GestureDetector(onTap : () async {
                                      final path = kycViewModel?.kycUserDataResponse?.items?.cancelCheque;
                                      if (path != null && path.isNotEmpty) {
                                        final file = await downloadFile(path, 'statement6Month.pdf');
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => ShowFilePage(file:file),
                                          ),
                                        );
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text('File not available')),
                                        );
                                      }
      
                                    },
                                    child: GestureDetector(onTap: () async {
                                      final path = kycViewModel?.kycUserDataResponse?.items?.cancelCheque;
                                      if (path != null && path.isNotEmpty) {
                                        final file = await downloadFile(path, 'cancel.pdf');
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => ShowFilePage(file:file),
                                          ),
                                        );
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text('File not available')),
                                        );
                                      }
                                    },child: fileUploadButton("Cancel Cheque"))),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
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



  Future<File> downloadFile(String url, String filename) async {
    final response = await http.get(Uri.parse(url));
    final bytes = response.bodyBytes;

    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$filename');

    return await file.writeAsBytes(bytes);
  }


}
