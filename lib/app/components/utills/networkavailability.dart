import 'dart:async';
import 'package:app_settings/app_settings.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:vyuvan_microfinance/app/components/values/colors.dart';

class NetworkAwareWidget extends StatefulWidget {
  final Widget child;

  const NetworkAwareWidget({Key? key, required this.child}) : super(key: key);

  @override
  State<NetworkAwareWidget> createState() => _NetworkAwareWidgetState();
}

class _NetworkAwareWidgetState extends State<NetworkAwareWidget> {
  late final Connectivity _connectivity;
  late final StreamSubscription _subscription;
  ScaffoldFeatureController<SnackBar, SnackBarClosedReason>? _snackbarController;

  @override
  void initState() {
    super.initState();
    _connectivity = Connectivity();

    // Listen to connectivity changes
    _subscription = _connectivity.onConnectivityChanged.listen((results) {
      final result = results.isNotEmpty ? results.first : ConnectivityResult.none;
      _handleConnectivityChange(result);
    });

    // Initial network check
    // _initialCheck();
  }

  // Future<void> _initialCheck() async {
  //   final results = await _connectivity.checkConnectivity();
  //   final result = results;
  //   _handleConnectivityChange(result as ConnectivityResult);
  // }



  Future<void> _handleConnectivityChange(ConnectivityResult result) async {
    final isConnected = result == ConnectivityResult.mobile || result == ConnectivityResult.wifi;

    // Now confirm real internet access
    bool hasInternet = false;
    if (isConnected) {
      try {
        final response = await http.get(Uri.parse('https://www.google.com'))
            .timeout(Duration(seconds: 5));
        hasInternet = response.statusCode == 200;
      } catch (_) {
        hasInternet = false;
      }
    }

    if (!hasInternet) {
      // Show persistent snackbar
      _snackbarController ??= ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("No internet connection"),
          backgroundColor: Colors.red,
          duration: Duration(days: 1),
        ),
      );
    } else {
      // Dismiss if back online
      _snackbarController?.close();
      _snackbarController = null;
    }
  }


  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}



class NoInternetWidget extends StatefulWidget {
  final Widget child;

  const NoInternetWidget({Key? key, required this.child}) : super(key: key);

  @override
  State<NoInternetWidget> createState() => _NoInternetWidgetState();
}

class _NoInternetWidgetState extends State<NoInternetWidget> with SingleTickerProviderStateMixin {
  bool isOffline = false;
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );

    Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> results) {
      setState(() {
        isOffline = results.every((result) => result == ConnectivityResult.none);
      });
      if (isOffline) {
        _controller.forward();
      }
    });

    checkInitialConnection();
  }

  Future<void> checkInitialConnection() async {
    var results = await Connectivity().checkConnectivity();
    setState(() {
      isOffline = results.every((result) => result == ConnectivityResult.none);
    });
    if (isOffline) {
      _controller.forward();
    }
  }

  Future<void> _openWifiSettings() async {
    // const url = 'wifi-settings:';
    // if (await canLaunchUrl(Uri.parse(url))) {
    //   await launchUrl(Uri.parse(url));
    // } else {
    //   // Fallback for Android
    //   const androidUrl = 'android.settings.WIFI_SETTINGS';
    //   if (await canLaunchUrl(Uri.parse(androidUrl))) {
    //     await launchUrl(Uri.parse(androidUrl));
    //   } else {
    //     _showErrorSnackbar('Could not open WiFi settings');
    //   }
    // }

    AppSettings.openAppSettingsPanel(AppSettingsPanelType.wifi);
  }

  Future<void> _openMobileDataSettings() async {
    const url = 'mobile-data-settings:';
    // if (await canLaunchUrl(Uri.parse(url))) {
    //   await launchUrl(Uri.parse(url));
    // } else {
    //   // Fallback for Android
    //   const androidUrl = 'android.settings.DATA_ROAMING_SETTINGS';
    //   if (await canLaunchUrl(Uri.parse(androidUrl))) {
    //     await launchUrl(Uri.parse(androidUrl));
    //   } else {
    //     _showErrorSnackbar('Could not open mobile data settings');
    //   }
    // }
    AppSettings.openAppSettingsPanel(AppSettingsPanelType.internetConnectivity);
  }

  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10)),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return isOffline ? _buildNoInternetUI(context) : widget.child;
  }

  Widget _buildNoInternetUI(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Center(
        child: ScaleTransition(
          scale: _animation,
          child: Container(
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10)),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: cardSecColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                    ),
                    Icon(Icons.wifi_off, size: 60, color: cardSecColor),
                  ],
                ),
                const SizedBox(height: 30),
                Text(
                  'Connection Lost',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800]),
                ),
                const SizedBox(height: 10),
                Text(
                  'Please enable WiFi or mobile data to continue',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600]),
                ),
                const SizedBox(height: 30),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.wifi, size: 20,color: Colors.white,),
                        label: const Text('WiFi',style: TextStyle(color: Colors.white),),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: cardSecColor,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: _openWifiSettings,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.mobile_friendly, size: 20,color: Colors.white,),
                        label: const Text('Mobile Data',style: TextStyle(color: Colors.white),),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: cardSecColor,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: _openMobileDataSettings,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                TextButton(
                  onPressed: () async {
                    await checkInitialConnection();
                  },
                  child: Text(
                    'TRY AGAIN',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: cardSecColor),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
