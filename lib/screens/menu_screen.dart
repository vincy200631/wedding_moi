
import 'package:flutter/material.dart';
import 'create_function_screen.dart';
import 'view_functions_screen.dart';
import 'my_profile_screen.dart';
import 'notification_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  final Color maroon = const Color(0xFF982044);

  Widget menuItem({
    required BuildContext context,
    required String title,
    required String icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 47,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Colors.white30,
              width: 0.7,
            ),
          ),
        ),
        child: Row(
          children: [
            Image.asset(
              'assets/images/$icon',
              width: 22,
              height: 22,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 17),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ),
            Image.asset(
              'assets/images/right_arrow_icon.png',
              width: 17,
              height: 17,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }

  void showMessage(BuildContext context, String message) {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.72,
      backgroundColor: maroon,
      child: SafeArea(
        child: Column(
          children: [
            menuItem(
              context: context,
              title: 'Home',
              icon: 'home.png',
              onTap: () {
                Navigator.pop(context);
              },
            ),

            menuItem(
              context: context,
              title: 'Create a Function',
              icon: 'create_a_function_pad.png',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const CreateFunctionScreen(),
                  ),
                );
              },
            ),

            menuItem(
              context: context,
              title: 'View Function',
              icon: 'view_function_icon.png',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const ViewFunctionScreen(),
                  ),
                );
              },
            ),

            menuItem(
              context: context,
              title: 'My Profile',
              icon: 'my_profile.png',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const MyProfileScreen(),
                  ),
                );
              },
            ),

            menuItem(
              context: context,
              title: 'Notifications',
              icon: 'notification_bell_icon.png',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const NotificationScreen(),
                  ),
                );
              },
            ),

            menuItem(
              context: context,
              title: 'Help',
              icon: 'help_icon.png',
              onTap: () {
                showMessage(context, 'Help selected');
              },
            ),

            menuItem(
              context: context,
              title: 'Share the App',
              icon: 'share_the_app_icon.png',
              onTap: () {
                showMessage(context, 'Share the App selected');
              },
            ),

            menuItem(
              context: context,
              title: 'Log Out',
              icon: 'logout_icon.png',
              onTap: () {
                showDialog(
                  context: context,
                  builder: (dialogContext) {
                    return AlertDialog(
                      title: const Text('Log Out'),
                      content: const Text(
                        'Are you sure you want to log out?',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(dialogContext);
                          },
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(dialogContext);
                            Navigator.pop(context);
                          },
                          child: const Text('Log Out'),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
