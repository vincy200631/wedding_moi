
import 'package:flutter/material.dart';
import 'dashboard_screen.dart';

class ApprovalScreen extends StatelessWidget {
  const ApprovalScreen({super.key});

  final Color maroon = const Color(0xFF982044);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // BACKGROUND AND WEDDING MOI LOGO

          Container(
            width: double.infinity,
            height: screenHeight * 0.36,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/background.png'),
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Center(
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 230,
                  height: 145,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),

          // WHITE APPROVAL PANEL

          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
              ),
              child: SafeArea(
                top: false,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 25,
                  ),
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/approval_icon.png',
                        width: 125,
                        height: 125,
                        fit: BoxFit.contain,
                      ),

                      const SizedBox(height: 25),

                      Text(
                        'Waiting for Admin Approval',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                          color: maroon,
                        ),
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        'Your registration has been submitted successfully. '
                        'Please wait while the admin reviews and approves your account.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 30),

                      // REFRESH BUTTON

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF9B2047),
                            foregroundColor: Colors.white,
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const DashboardScreen(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.refresh),
                          label: const Text(
                            'REFRESH',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
