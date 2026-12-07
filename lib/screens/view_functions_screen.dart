
import 'package:flutter/material.dart';
import 'view_collection_details_screen.dart';

class ViewFunctionScreen extends StatelessWidget {
  const ViewFunctionScreen({super.key});

  static const Color maroon = Color(0xFF982044);

  final List<Map<String, String>> functions = const [
    {
      'name': 'Wedding Function',
      'date': '15 December 2026',
      'venue': 'ABC Marriage Hall',
      'persons': '25',
      'total': '₹25,000',
    },
    {
      'name': 'Engagement Function',
      'date': '20 December 2026',
      'venue': 'XYZ Mahal',
      'persons': '15',
      'total': '₹15,000',
    },
    {
      'name': 'Reception Function',
      'date': '25 December 2026',
      'venue': 'Grand Palace',
      'persons': '30',
      'total': '₹30,000',
    },
  ];

  Widget detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 115,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: maroon,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Image.asset(
            'assets/images/back_arrow_icon.png',
            width: 24,
            height: 24,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'View Functions',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: functions.length,
        itemBuilder: (context, index) {
          final function = functions[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 3,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const ViewCollectionDetailsScreen(),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      function['name']!,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: maroon,
                      ),
                    ),
                    const SizedBox(height: 12),
                    detailRow('Date', function['date']!),
                    detailRow('Venue', function['venue']!),
                    detailRow('Total Persons', function['persons']!),
                    detailRow('Total Amount', function['total']!),
                    const SizedBox(height: 8),
                    const Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        'View Details →',
                        style: TextStyle(
                          color: maroon,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
