// ignore_for_file: prefer_interpolation_to_compose_strings

class AppUrl {
   static var baseUrl = 'http://192.168.1.27:3000/'; // local URL
   // static var baseUrl = 'http://13.233.152.150:3000/'; // live URL

  static var signEndPint = baseUrl + 'api/auth/signup';
  static var loginEndPint = baseUrl + 'api/auth/login';
  static var otpEndPint = baseUrl + 'api/auth/verify-otp';
  static var basicDetails = baseUrl+ 'register/basicDetails/';

  //Kyc
  static var fetchUserDetails = baseUrl + 'api/users/getUserDetails';
  static var addKycDetails = baseUrl + 'api/users/addkyc';
  static var fetchKycDetails = baseUrl + 'api/users/getKycByUserId';

  //personal Loan

  static var applyPersonalLoan = baseUrl + 'api/users/apply';

  //Loan status
  static var pendingLoanApi = baseUrl + 'api/users/getLoanHistoryUserId';

  //loan Details
  static var loanDetailsApi = baseUrl + 'api/users/getLoanHistoryUserIdAfterApproval/';

  //aadhar verification
  static var aadharVerificationApi = baseUrl + 'api/users/sendAdharOtp';
   static var aadharOtpVerificationApi = baseUrl + 'api/users/verifyAdharOtp';


   //Caches
    static var cachesApi = baseUrl + 'api/getuser/clearCacheOfUser';




}