
import 'package:flutter/material.dart';

class ViewDetailsScreen extends StatelessWidget {
  const ViewDetailsScreen({super.key});

  static const Color maroon = Color(0xFF982044);

  final List<Map<String, String>> functions = const [
    {
      'name': 'Marriage Function',
      'date': 'July 18, 2023',
      'amount': '₹ 5000',
      'image': 'assets/images/cupboard_image.png',
    },
    {
      'name': 'Marriage Function',
      'date': 'July 18, 2023',
      'amount': '₹ 5000',
      'image': 'assets/images/gold_bangles.png',
    },
    {
      'name': 'Marriage Function',
      'date': 'July 18, 2023',
      'amount': '',
      'image': 'assets/images/cot_image.png',
    },
    {
      'name': 'Marriage Function',
      'date': 'July 18, 2023',
      'amount': '₹ 5000',
      'image': 'assets/images/gold_ring.png',
    },
    {
      'name': 'Marriage Function',
      'date': 'July 18, 2023',
      'amount': '₹ 5000',
      'image': 'assets/images/cot_image.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: maroon,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Image.asset(
            'assets/images/back_arrow_icon.png',
            width: 23,
            height: 23,
          ),
        ),
        title: const Text(
          'View Details',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        children: [
          // Profile section
          Container(
            width: double.infinity,
            color: maroon,
            padding: const EdgeInsets.only(
              top: 8,
              bottom: 30,
            ),
            child: Column(
              children: [
                Image.asset(
                  'assets/images/profile_icon.png',
                  width: 65,
                  height: 65,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Ganesh',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Anna Nagar Chennai',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  '+91 9876543210',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          // Collection cards
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(22),
                ),
              ),
              child: ListView.builder(
                itemCount: functions.length,
                itemBuilder: (context, index) {
                  final item = functions[index];
                  final isRight = index.isOdd;

                  return Align(
                    alignment: isRight
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.88,
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F2F2),
                        borderRadius: BorderRadius.circular(13),
                        border: Border.all(
                          color: const Color(0xFFE8E8E8),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['name']!,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  item['date']!,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          if (item['image']!.isNotEmpty)
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Image.asset(
                                item['image']!,
                                width: 48,
                                height: 38,
                                fit: BoxFit.cover,
                              ),
                            ),

                          if (item['amount']!.isNotEmpty) ...[
                            const SizedBox(width: 10),
                            Text(
                              item['amount']!,
                              style: const TextStyle(
                                color: maroon,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}