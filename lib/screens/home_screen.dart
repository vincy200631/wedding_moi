import 'reset_password_screen.dart';
import 'dart:async';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<TextEditingController> otpControllers =
      List.generate(4, (index) => TextEditingController());

  final List<FocusNode> otpFocusNodes =
      List.generate(4, (index) => FocusNode());

  int secondsRemaining = 30;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer?.cancel();

    setState(() {
      secondsRemaining = 30;
    });

    timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (secondsRemaining > 0) {
          setState(() {
            secondsRemaining--;
          });
        } else {
          timer.cancel();
        }
      },
    );
  }

  void resendOTP() {
    for (var controller in otpControllers) {
      controller.clear();
    }

    otpFocusNodes[0].requestFocus();
    startTimer();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('OTP resend requested'),
      ),
    );
  }

  void verifyOTP() {
  String otp = otpControllers
      .map((controller) => controller.text)
      .join();

  if (otp.length != 4) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please enter all 4 OTP digits'),
      ),
    );
    return;
  }

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const ResetPasswordScreen(),
    ),
  );
}

  @override
  void dispose() {
    timer?.cancel();

    for (var controller in otpControllers) {
      controller.dispose();
    }

    for (var node in otpFocusNodes) {
      node.dispose();
    }

    super.dispose();
  }

  
@override
Widget build(BuildContext context) {
  return Scaffold(
    resizeToAvoidBottomInset: true,
    body: Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/background.png'),
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
      ),
      child: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height,
          ),
          child: Column(
            children: [
              // WEDDING MOI LOGO

              const SizedBox(height: 55),

              Image.asset(
                'assets/images/logo.png',
                width: 230,
                height: 125,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 20),

              // VERIFICATION PANEL

              Container(
                width: double.infinity,
                constraints: BoxConstraints(
                  minHeight:
                      MediaQuery.of(context).size.height - 180,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 20,
                ),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                  ),
                ),
                child: Column(
                  children: [
                    const Text(
                      'VERIFICATION',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // FOUR OTP BOXES

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceEvenly,
                      children: List.generate(4, (index) {
                        return SizedBox(
                          width: 48,
                          height: 48,
                          child: TextField(
                            controller: otpControllers[index],
                            focusNode: otpFocusNodes[index],
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.center,
                            maxLength: 1,
                            style: const TextStyle(
                              fontSize: 22,
                              color: Color(0xFF9B2047),
                              fontWeight: FontWeight.bold,
                            ),
                            decoration: InputDecoration(
                              counterText: '',
                              filled: true,
                              fillColor: const Color(0xFFF3F3F3),
                              contentPadding: EdgeInsets.zero,
                              border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(30),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(30),
                                borderSide: const BorderSide(
                                  color: Color(0xFF9B2047),
                                ),
                              ),
                            ),
                            onChanged: (value) {
                              if (value.isNotEmpty && index < 3) {
                                otpFocusNodes[index + 1]
                                    .requestFocus();
                              } else if (value.isEmpty && index > 0) {
                                otpFocusNodes[index - 1]
                                    .requestFocus();
                              }
                            },
                          ),
                        );
                      }),
                    ),

                    const SizedBox(height: 25),

                    // COUNTDOWN

                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black,
                        ),
                        children: [
                          const TextSpan(
                            text: 'Re-send code in ',
                          ),
                          TextSpan(
                            text: '$secondsRemaining sec',
                            style: const TextStyle(
                              color: Color(0xFF9B2047),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // RESEND OTP

                    TextButton(
                      onPressed: secondsRemaining == 0
                          ? resendOTP
                          : null,
                      child: const Text(
                        'Resend OTP',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF85213F),
                        ),
                      ),
                    ),

                    // CHANGE NUMBER

                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        'Change number',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF85213F),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // VERIFY OTP BUTTON

                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF9B2047),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: verifyOTP,
                        child: const Text(
                          'VERIFY OTP',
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
            ],
          ),
        ),
      ),
    ),
  );
}
}