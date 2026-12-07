
import 'package:flutter/material.dart';
import 'approval_screen.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() =>
      _UpdateProfileScreenState();
}

class _UpdateProfileScreenState
    extends State<UpdateProfileScreen> {

  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool hidePassword = true;
  bool hideConfirmPassword = true;

  String? selectedDistrict;

  final Color maroon = const Color(0xFF982044);

  final List<String> districts = [
    'Chennai',
    'Coimbatore',
    'Madurai',
    'Thoothukudi',
    'Tirunelveli',
    'Trichy',
    'Salem',
    'Erode',
    'Vellore',
    'Kanyakumari',
  ];

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  InputDecoration fieldDecoration(
      String hint, String iconPath) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 12),

      prefixIcon: Padding(
        padding: const EdgeInsets.all(11),
        child: Image.asset(
          iconPath,
          width: 20,
          height: 20,
        ),
      ),

      filled: true,
      fillColor: const Color(0xFFF2F2F2),

      contentPadding: const EdgeInsets.symmetric(
        vertical: 12,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,

      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              'assets/images/background.png',
            ),
            fit: BoxFit.cover,
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [

                const SizedBox(height: 10),

                // WEDDING MOI LOGO

                Image.asset(
                  'assets/images/logo.png',
                  width: 150,
                  height: 90,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 10),

                // WHITE SIGNUP PANEL

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 18,
                  ),

                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),

                  child: Form(
                    key: formKey,

                    child: Column(
                      children: [

                        const Text(
                          'SIGNUP',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 15),

                        // NAME

                        TextFormField(
                          controller: nameController,
                          decoration: fieldDecoration(
                            'Name',
                            'assets/images/name_icon.png',
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Enter your name';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 8),

                        // MOBILE NUMBER

                        TextFormField(
                          controller: phoneController,
                          keyboardType: TextInputType.phone,
                          maxLength: 10,
                          decoration: fieldDecoration(
                            'Mobile Number',
                            'assets/images/phone.png',
                          ).copyWith(counterText: ''),
                          validator: (value) {
                            if (value == null ||
                                value.length != 10) {
                              return 'Enter valid mobile number';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 8),

                        // EMAIL

                        TextFormField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: fieldDecoration(
                            'Email',
                            'assets/images/email_icon.png',
                          ),
                          validator: (value) {
                            if (value == null ||
                                !value.contains('@')) {
                              return 'Enter valid email';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 8),

                        // PASSWORD

                        TextFormField(
                          controller: passwordController,
                          obscureText: hidePassword,
                          decoration: fieldDecoration(
                            'Password',
                            'assets/images/password.png',
                          ).copyWith(
                            suffixIcon: IconButton(
                              icon: Image.asset(
                                'assets/images/eye_off_icon.png',
                                width: 18,
                                height: 18,
                              ),
                              onPressed: () {
                                setState(() {
                                  hidePassword = !hidePassword;
                                });
                              },
                            ),
                          ),
                          validator: (value) {
                            if (value == null ||
                                value.length < 6) {
                              return 'Minimum 6 characters required';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 8),

                        // CONFIRM PASSWORD

                        TextFormField(
                          controller: confirmPasswordController,
                          obscureText: hideConfirmPassword,
                          decoration: fieldDecoration(
                            'Confirm Password',
                            'assets/images/password.png',
                          ).copyWith(
                            suffixIcon: IconButton(
                              icon: Image.asset(
                                'assets/images/eye_off_icon.png',
                                width: 18,
                                height: 18,
                              ),
                              onPressed: () {
                                setState(() {
                                  hideConfirmPassword =
                                      !hideConfirmPassword;
                                });
                              },
                            ),
                          ),
                          validator: (value) {
                            if (value != passwordController.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 8),

                        // DISTRICT

                        DropdownButtonFormField<String>(
                          value: selectedDistrict,
                          isExpanded: true,

                          decoration: fieldDecoration(
                            'District',
                            'assets/images/district_icon.png',
                          ),

                          icon: Image.asset(
                            'assets/images/down_arrow.png',
                            width: 18,
                            height: 18,
                          ),

                          items: districts.map((district) {
                            return DropdownMenuItem<String>(
                              value: district,
                              child: Text(
                                district,
                                style: const TextStyle(
                                  fontSize: 12,
                                ),
                              ),
                            );
                          }).toList(),

                          onChanged: (value) {
                            setState(() {
                              selectedDistrict = value;
                            });
                          },

                          validator: (value) {
                            if (value == null) {
                              return 'Please select district';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 18),

                        // SIGNUP BUTTON

                        SizedBox(
                          width: double.infinity,
                          height: 45,

                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: maroon,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(30),
                              ),
                            ),

                           onPressed: () {
  if (formKey.currentState!.validate()) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ApprovalScreen(),
      ),
    );
  }
},

                            child: const Text('SIGN UP'),
                          ),
                        ),

                        const SizedBox(height: 10),
                      ],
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
}
