
import 'package:flutter/material.dart';

class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({super.key});

  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  final Color maroon = const Color(0xFF982044);

  String selectedDistrict = 'Chennai';
  String selectedArea = 'Anna Nagar';

  final List<String> districts = [
    'Chennai',
    'Madurai',
    'Coimbatore',
    'Thoothukudi',
    'Tirunelveli',
    'Trichy',
  ];

  final List<String> areas = [
    'Anna Nagar',
    'T Nagar',
    'Velachery',
    'Adyar',
    'Tambaram',
  ];

  Widget profileField({
    required String icon,
    required String value,
    bool dropdown = false,
    VoidCallback? onTap,
  }) {
    return Container(
      height: 46,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F3F3),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Image.asset(
            icon,
            width: 21,
            height: 21,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 17),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (dropdown)
            InkWell(
              onTap: onTap,
              child: Image.asset(
                'assets/images/down_arrow.png',
                width: 18,
                height: 18,
              ),
            ),
        ],
      ),
    );
  }

  Future<void> selectDistrict() async {
    final value = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => ListView(
        shrinkWrap: true,
        children: districts.map((district) {
          return ListTile(
            title: Text(district),
            onTap: () {
              Navigator.pop(context, district);
            },
          );
        }).toList(),
      ),
    );

    if (value != null) {
      setState(() {
        selectedDistrict = value;
      });
    }
  }

  Future<void> selectArea() async {
    final value = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => ListView(
        shrinkWrap: true,
        children: areas.map((area) {
          return ListTile(
            title: Text(area),
            onTap: () {
              Navigator.pop(context, area);
            },
          );
        }).toList(),
      ),
    );

    if (value != null) {
      setState(() {
        selectedArea = value;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top maroon profile section
            Container(
              width: double.infinity,
              height: 245,
              decoration: BoxDecoration(
                color: maroon,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(22),
                  bottomRight: Radius.circular(22),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Image.asset(
                            'assets/images/back_arrow_icon.png',
                            width: 22,
                            height: 22,
                          ),
                        ),
                        const Text(
                          'My Profile',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    CircleAvatar(
                      radius: 32,
                      backgroundColor: Colors.white,
                      child: ClipOval(
                        child: Image.asset(
                          'assets/images/profile_icon.png',
                          width: 62,
                          height: 62,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      'Ganesh',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Profile details section
            Transform.translate(
              offset: const Offset(0, -1),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 30),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(22),
                    topRight: Radius.circular(22),
                  ),
                ),
                child: Column(
                  children: [
                    profileField(
                      icon: 'assets/images/name_icon.png',
                      value: 'Ganesh',
                    ),

                    profileField(
                      icon: 'assets/images/phone.png',
                      value: '+91 9876543210',
                    ),

                    profileField(
                      icon: 'assets/images/email_icon.png',
                      value: 'test@gmail.com',
                    ),

                    profileField(
                      icon: 'assets/images/district_icon.png',
                      value: selectedDistrict,
                      dropdown: true,
                      onTap: selectDistrict,
                    ),

                    profileField(
                      icon: 'assets/images/district_icon.png',
                      value: selectedArea,
                      dropdown: true,
                      onTap: selectArea,
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Update Profile selected',
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: maroon,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          'UPDATE PROFILE',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
