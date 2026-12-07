
import 'package:flutter/material.dart';

import 'menu_screen.dart';
import 'create_function_screen.dart';
import 'view_functions_screen.dart';
import 'notification_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  final Color maroon = const Color(0xFF982044);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      drawer: const MenuScreen(),

      // MAROON APP BAR
      appBar: AppBar(
        backgroundColor: maroon,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),

        leading: Builder(
          builder: (context) {
            return IconButton(
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
              icon: Image.asset(
                'assets/images/hamburger_icon.png',
                width: 25,
                height: 25,
              ),
            );
          },
        ),

        title: Image.asset(
          'assets/images/logo.png',
          height: 42,
          fit: BoxFit.contain,
        ),

        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const NotificationScreen(),
                ),
              );
            },
            icon: Image.asset(
              'assets/images/notification_icon.png',
              width: 23,
              height: 23,
            ),
          ),
        ],
      ),

      // HOME SCREEN BODY
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // WEDDING BANNER
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                'assets/images/home_banner.png',
                width: double.infinity,
                height: 150,
                fit: BoxFit.cover,
              ),
            ),

            // SPACE
            Padding(
              padding: const EdgeInsets.only(top: 28, bottom: 10),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 2,

                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 18,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.2,
                ),

                itemBuilder: (context, index) {

                  final List<Map<String, dynamic>> items = [
                    {
                      'title': 'CREATE FUNCTIONS',
                      'image':
                          'assets/images/create_function_icon.png',
                    },
                    {
                      'title': 'VIEW FUNCTIONS',
                      'image':
                          'assets/images/view_function_icon.png',
                    },
                  ];

                  return InkWell(
                    borderRadius: BorderRadius.circular(15),

                    onTap: () {
                      if (index == 0) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const CreateFunctionScreen(),
                          ),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const ViewFunctionScreen(),
                          ),
                        );
                      }
                    },

                    child: Container(
                      decoration: BoxDecoration(
                        color: maroon,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 4,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          Image.asset(
                            items[index]['image'],
                            height: 48,
                            width: 48,
                            fit: BoxFit.contain,
                          ),

                          Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Text(
                              items[index]['title'],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'DM Serif Display',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // LATEST FUNCTION HEADING
            Padding(
              padding: const EdgeInsets.only(
                top: 22,
                bottom: 12,
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  const Text(
                    'Latest Function',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'DM Serif Display',
                      color: Colors.black,
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const ViewFunctionScreen(),
                        ),
                      );
                    },

                    child: const Text(
                      'View All',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // FUNCTION DETAILS CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: const Color(0xFFF2F2F2),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.10),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    'Wedding Function',
                    style: TextStyle(
                      color: Color(0xFF982044),
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'DM Serif Display',
                    ),
                  ),

                  const Padding(
                    padding: EdgeInsets.only(top: 10),
                    child: Column(
                      children: [

                        FunctionDetail(
                          title: 'Date',
                          value: '09 July 2023',
                        ),

                        FunctionDetail(
                          title: 'Venue',
                          value: 'Chennai',
                        ),

                        FunctionDetail(
                          title: 'Moi Persons',
                          value: '59',
                        ),

                        FunctionDetail(
                          title: 'Total Moi',
                          value: '₹ 1,30,001',
                        ),

                      ],
                    ),
                  ),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}

// FUNCTION DETAILS ROW
class FunctionDetail extends StatelessWidget {
  final String title;
  final String value;

  const FunctionDetail({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),

      child: Row(
        children: [

          Expanded(
            flex: 2,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black87,
              ),
            ),
          ),

          const Text(
            ':',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),

          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}
