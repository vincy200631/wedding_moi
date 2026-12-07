
import 'package:flutter/material.dart';
import 'view_details_screen.dart';
import 'add_collection_screen.dart';

class ViewCollectionDetailsScreen extends StatefulWidget {
  const ViewCollectionDetailsScreen({super.key});

  @override
  State<ViewCollectionDetailsScreen> createState() =>
      _ViewCollectionDetailsScreenState();
}

class _ViewCollectionDetailsScreenState
    extends State<ViewCollectionDetailsScreen> {
  final Color maroon = const Color(0xFF982044);

  final TextEditingController searchController =
      TextEditingController();

  final List<Map<String, dynamic>> members = [
    {
      'name': 'Member 1',
      'city': 'Chennai',
      'amount': '₹5,000',
      'image': 'assets/images/cupboard_image.png',
      'secondImage': 'assets/images/gold_bangles.png',
    },
    {
      'name': 'Member 2',
      'city': 'Madurai',
      'amount': '₹3,000',
      'image': 'assets/images/cot_image.png',
      'secondImage': 'assets/images/gold_ring.png',
    },
    {
      'name': 'Member 3',
      'city': 'Coimbatore',
      'amount': '₹2,000',
      'image': 'assets/images/cupboard_image.png',
      'secondImage': 'assets/images/gold_bangles.png',
    },
    {
      'name': 'Member 4',
      'city': 'Chennai',
      'amount': '₹4,000',
      'image': 'assets/images/cot_image.png',
      'secondImage': 'assets/images/gold_ring.png',
    },
  ];

  List<Map<String, dynamic>> get filteredMembers {
    return members.where((member) {
      return member['name']
          .toString()
          .toLowerCase()
          .contains(searchController.text.toLowerCase());
    }).toList();
  }

  void showImagePopup(String firstImage, String secondImage) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Collection Images',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Image.asset(
                        firstImage,
                        height: 130,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Image.asset(
                        secondImage,
                        height: 130,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildMemberCard(Map<String, dynamic> member) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.10),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Image.asset(
            'assets/images/profile_icon.png',
            width: 42,
            height: 42,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ViewDetailsScreen(),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    member['name'],
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    member['city'],
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    member['amount'],
                    style: TextStyle(
                      fontSize: 13,
                      color: maroon,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          InkWell(
            onTap: () {
              showImagePopup(
                member['image'],
                member['secondImage'],
              );
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                member['image'],
                width: 65,
                height: 65,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: maroon,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Image.asset(
            'assets/images/back_arrow_icon.png',
            width: 22,
            height: 22,
          ),
        ),
        title: const Text(
          'View Collection Details',
          style: TextStyle(fontSize: 17),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: 'Search Member',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 15,
                ),
              ),
            ),
            const SizedBox(height: 18),

            Text(
              'Total Members: ${members.length}',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Collection Details',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 15),

            ...filteredMembers.map(
              (member) => buildMemberCard(member),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: maroon,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddCollectionScreen(),
            ),
          );
        },
        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }
}
