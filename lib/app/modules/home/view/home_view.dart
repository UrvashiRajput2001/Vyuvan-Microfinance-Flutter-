import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:vyuvan_microfinance/app/components/utills/networkavailability.dart';
import 'package:vyuvan_microfinance/app/modules/aadhar_verfication/view/aadhar_verfication_view.dart';
import 'package:vyuvan_microfinance/app/modules/calculator/view/calculator_view.dart';
import 'package:vyuvan_microfinance/app/modules/credit_score/view/credit_score_view.dart';
import 'package:vyuvan_microfinance/app/modules/home/viewmodel/home_view_model.dart';
import 'package:vyuvan_microfinance/app/modules/loan_history/view/loan_history_view.dart';
import 'package:vyuvan_microfinance/app/modules/loan_transaction/view/loan_transaction_view.dart';
import 'package:vyuvan_microfinance/app/modules/personal_Loan/view/personal_loan_view.dart';
import 'package:vyuvan_microfinance/app/modules/profile/view/profile_view.dart';

import '../../../components/utills/sign_model.dart';
import '../../../components/utills/user_view_model.dart';
import '../../../components/values/colors.dart';
import '../../auth/login/view/login_view.dart';
import '../../design/card_design.dart';
import '../../kyc/view/kyc_details.dart';
import '../../kyc/view/kyc_view.dart';
import '../../kyc/viewmodel/kyc_view_model.dart';



// Main HomeView
class HomeView extends StatefulWidget {
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  bool _isUserLoading = false;
  bool _isKycLoading = false;
  bool _isCardLoading = false;


  bool get _isLoading => _isUserLoading || _isKycLoading;

  String kycStatus = "Not Verified";
  Color kyccolor = Colors.red;
  int _selectedCardIndex = -1;

  List<String> titles = [
    "Personal Loan",
    "Business Loan",
    "Home Loan",
    "Gold Loan"
  ];

  List<String> icons = [
    "assets/images/personal_loan.png",
    "assets/images/business_image.png",
    "assets/images/home_loan.png",
    "assets/images/gold_loan_img.png"
  ];

  final backgrounds = [
    "assets/images/bg_img_4.png",
    "assets/images/bg_img_3.png",
    "assets/images/bg_img_2.png",
    "assets/images/bg_img_1.png",
  ];

  List<String> subtitles = [
    'Get instant personal loans for medical, travel, or urgent cash needs with easy EMIs.',
    'Grow your business with hassle-free loans for working capital or equipment purchase needs.',
    'Buy your dream home with flexible financing options and low interest.',
    'Unlock the value of your gold with secure and quick disbursal at best interest rates.',
  ];



  Future<void> fetchUserDetails() async {
    final authViewModel = Provider.of<KycViewModel>(context, listen: false);

    final userData = await UserViewModel().getUser();
    final headers = {
      "token": userData.token.toString(),
    };

    setState(() => _isUserLoading = true);

    await authViewModel.fetchUserDetails(headers, context);

    setState(() => _isUserLoading = false);
  }

  Future<void> fetchKycDetails() async {
    final authViewModel = Provider.of<KycViewModel>(context, listen: false);

    final userData = await UserViewModel().getUser();
    final headers = {
      "token": userData.token.toString(),
    };

    setState(() => _isKycLoading = true);

    await authViewModel.fetchKycDetails(headers, context);

    setState(() => _isKycLoading = false);
  }

  Future<void> fetchCachesDetails() async {
    final authViewModel = Provider.of<HomeViewModel>(context, listen: false);

    final userData = await UserViewModel().getUser();
    final headers = {
      "token": userData.token.toString(),
    };

    setState(() => _isKycLoading = true);

    await authViewModel.cachesApi(headers, context);

    setState(() => _isKycLoading = false);
  }


  Future<bool> _onBackPressed() async {
    return await showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.all(20),
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                spreadRadius: 2,
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header with icon
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: themeColor1,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.exit_to_app, color: greencolor, size: 30),
              ),
              SizedBox(height: 20),

              // Title
              Text('Exit App',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  letterSpacing: 0.5,
                ),
              ),
              SizedBox(height: 12),

              // Content
              Text('Are you sure you want to exit?',
                style: TextStyle(
                  color: circleColor,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 25),

              // Buttons row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.only(right: 10),
                      height: 45,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: greencolor,
                          side: BorderSide(color: greencolor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          backgroundColor: themeColor1.withOpacity(0.5),
                        ),
                        onPressed: () => Navigator.of(context).pop(false),
                        child: Text('CANCEL',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Exit button
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.only(left: 10),
                      height: 45,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: greencolor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                        ),
                        onPressed: () => Navigator.of(context).pop(true),
                        child: Text('EXIT',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ) ?? false;
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 300), () {
      fetchUserDetails();
      fetchKycDetails();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return NoInternetWidget(
      child: WillPopScope(
        onWillPop: _onBackPressed,
        child: SafeArea(
          child: Scaffold(
            key: _scaffoldKey,
            drawer: _buildNavigationDrawer(context),
            body: Stack(
              children: [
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        headBuild(),
                        _textBuild(),
                        cardLoan(),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                          child: const Text(
                            "Loan Categories",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 20,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 500,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: List.generate(titles.length, (index) {
                              double topPosition = 55.0 * index;

                              return AnimatedPositioned(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                                top: topPosition,
                                left: 0,
                                right: 0,
                                child: LoanCategoryCard(
                                  title: titles[index],
                                  subtitle: subtitles[index],
                                  iconAsset: icons[index],
                                  backgroundImageAsset: backgrounds[index],
                                  isSelected: false,
                                  onCardTap: () {
                                    setState(() {
                                      // Move tapped card to last
                                      final tappedTitle = titles.removeAt(index);
                                      final tappedIcon = icons.removeAt(index);
                                      final tappedSubtitle = subtitles.removeAt(index);

                                      titles.add(tappedTitle);
                                      icons.add(tappedIcon);
                                      subtitles.add(tappedSubtitle);
                                    });
                                  },
                                  onApply: () async {
                                    setState(() {
                                      _isCardLoading = true;
                                    });
                                    await Future.delayed(const Duration(milliseconds: 400));
                                    setState(() {
                                      _isCardLoading = false;
                                    });
                                    Navigator.of(context).push(
                                      MaterialPageRoute(builder: (_) => CreditScoreView()),
                                    );
                                  },
                                ),
                              );
                            }),
                          ),
                        ),


                      ],
                    ),
                  ),
                ),
                if (_isLoading || _isCardLoading)
                  Positioned.fill(
                    child: Container(
                      color: Colors.black.withOpacity(0.4),
                      child: Center(
                        child: CircularProgressIndicator(color: Colors.brown),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget headBuild() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15, 15, 20, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => _scaffoldKey.currentState?.openDrawer(),
            child: Image.asset(
              "assets/icons/menu_icon.png",
              height: 25,
            ),
          ),
          Image.asset(
            "assets/images/vyuvan_logo.png",
            height: 25,
          ),
          const Icon(Icons.notifications, color: Colors.white, size: 25),
        ],
      ),
    );
  }

  Widget _textBuild() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Get ',
                style: TextStyle(
                  fontSize: 50, // slightly smaller
                  height: 1.1, // reduce line height
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              Text(
                'Loans',
                style: TextStyle(
                  fontSize: 50,
                  height: 1.1,
                  fontWeight: FontWeight.w500,
                  color: greencolor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4), // small gap
          const Text(
            'in Minutes',
            style: TextStyle(
              fontSize: 48,
              height: 1.1,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Meet financial needs and achieve specific goals.',
            style: TextStyle(
              fontSize: 16,
              height: 1.2,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget cardLoan() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Card(
        color: cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center, // Ring vertically centered
            children: [
              // Left-aligned Column
              Expanded( // Optional: if you want spacing between column and ring
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildStatusTab('Active Loan', greencolor),
                    const SizedBox(height: 15),
                    _buildStatusTab('Pending Loan', Colors.white),
                    const SizedBox(height: 15),
                    _buildStatusTab('Closed Loan', Colors.black),
                  ],
                ),
              ),

              // Center-aligned ring
              CustomPaint(
                size: const Size(100, 100),
                painter: RingPainter(),
              ),
            ],
          ),


        ),
      ),
    );
  }

  Widget _buildStatusTab(String title, Color color) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
          ),
        ),
        const SizedBox(width: 10),
        Text(title, style: const TextStyle(color: Colors.white)),
      ],
    );
  }

  Widget _buildNavigationDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: cardColor,
      child: Column(
        children: [
          const SizedBox(height: 30),
          Row(
            children: [
              const SizedBox(width: 10),
               ClipOval(
                child: Container(
                  color: Colors.grey,
                  child: Center(
                    child: Icon(
                      Icons.person,
                      color: Colors.white, // grey icon
                      size: 40,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:  [
                  Consumer<KycViewModel>(
                     builder: (context, kycViewModel, child) {
                    return Text(kycViewModel.UserDataResponse?.item?.name?? 'User Name',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 22));
                  }),
                  Text('Active status',
                      style: TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.w300,
                          fontSize: 14)),
                ],
              )
            ],
          ),
          const SizedBox(height: 30),

          GestureDetector(


              onTap: () async {

                final authViewModel = Provider.of<KycViewModel>(context, listen: false);




                // Now check if KYC data exists

                if(authViewModel.UserDataResponse?.item?.isAdharVerified == false){
                  print('aasync');

                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => AadharVerificationView()),
                  );
                  Fluttertoast.showToast(
                    msg: "Please complete Aadhar Verification",
                    toastLength: Toast.LENGTH_SHORT,
                    gravity: ToastGravity.BOTTOM,
                    backgroundColor: Colors.red,
                    textColor: Colors.white,
                  );
                  return;
                }else if(authViewModel.UserDataResponse?.item?.isAdharVerified ==true) {
                  final userData = await UserViewModel().getUser();
                  final headers = {
                    "token": userData.token.toString(),
                  };

                  await authViewModel.fetchKycDetails(headers, context);

                  final kycData = authViewModel.kycUserDataResponse;

                  if (kycData?.items?.aadhaarNumber.isEmpty ?? true) {
                  kycStatus = "Not Verified";
                  kyccolor = Colors.red;
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => KYCStepperForm()),
                  );
                } else {
                  kycStatus = "Verified";
                  kyccolor = Colors.green;
                  // Navigate to KYC Detail screen
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => KycDetailScreen()),
                  );
                }
              }

              // Navigate to the next screen

            },
            child: Container(
              child: Row(
                children: [
                  const SizedBox(width: 40),
                 Image.asset('assets/icons/kyc_icon.png',height: 24,width: 24,),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('KYC Status',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                              fontSize: 20)),
                      Text(kycStatus,
                          style: TextStyle(
                              color: kyccolor,
                              fontWeight: FontWeight.w300,
                              fontSize: 14)),
                    ],
                  )
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),

    Flexible(
    child: ListView(
    padding: const EdgeInsets.only(bottom: 24),
    children: [
    GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => LoanHistoryView()),
        );
      },
      child: _buildDrawerItem('assets/icons/recent_loan_icon.png', 'Loan History'),
    ),
    GestureDetector(onTap : ()
    {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => LoanTransactionView()),
      );
    }, child: _buildDrawerItem('assets/icons/tansaction_loan_icon.png', 'Transaction History')),
    GestureDetector(onTap : () {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => CreditScoreView()),
      );
    },child: _buildDrawerItem('assets/icons/credit_score_icon.png', 'Credit Score')),
    GestureDetector(onTap: (){
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => ProfileView()),
      );
    },child: _buildDrawerItem('assets/icons/profile_details_icon.png', 'Profile Details')),
    _buildDrawerItem('assets/icons/refferal_icon.png', 'Referral'),
    GestureDetector( onTap : (){
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => CalculatorView()),
      );
    },child: _buildDrawerItem('assets/icons/calculator_icon.png', 'Loan Calculator')),
    _buildDrawerItem('assets/icons/faq_icon.png', 'FaQ'),
    _buildDrawerItem('assets/icons/ticket_icon.png', 'Support/Ticket'),
    _buildDrawerItem('assets/icons/about_icon.png', 'About VYUVAN'),
    GestureDetector(child: _buildDrawerItem('assets/icons/caches_icon.png', 'Cache Clear'),onTap: () {

       fetchCachesDetails();

      // Clear cache logic here
      Fluttertoast.showToast(
        msg: "Cache Cleared Successfully",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.black87,
        textColor: Colors.white,
      );
    }),
    const SizedBox(height: 30),

    // ✅ Logout inside ListView
    GestureDetector(
    onTap: () {
    Provider.of<UserViewModel>(context, listen: false).remove();
    Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute(builder: (_) => LoginView()),
    (route) => false,
    );
    Fluttertoast.showToast(
    msg: "Logout Successfully",
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    backgroundColor: Colors.black87,
    textColor: Colors.white,
    );
    },
    child: Padding(
    padding: const EdgeInsets.symmetric(horizontal: 40),

    child:  Row(
      children: [
        const SizedBox(height: 40),

        Text(
        'Logout',
        style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w900,
        fontSize: 24,
        ),
        ),
      ],
    ),

    ),
    ),

      ]
    ),
    )
        ],
      ),
    );
  }

  Widget _buildDrawerItem(String icon, String title) {
    return Container(
      child: Column(
        children: [
          SizedBox(height: 20,),
          Row(
            children: [
              SizedBox(width: 40,),
              Image.asset(icon,height: 24,width: 24,),
              SizedBox(width: 10,),
              Center(child: Text(title, style: const TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.bold  ),)),
            ],
          ),
        ],
      ),
    );
  }
}