
import 'package:flutter/material.dart';

class AddCollectionScreen extends StatefulWidget {
  const AddCollectionScreen({super.key});

  @override
  State<AddCollectionScreen> createState() =>
      _AddCollectionScreenState();
}

class _AddCollectionScreenState extends State<AddCollectionScreen> {
  final Color maroon = const Color(0xFF982044);

  final TextEditingController nameController = TextEditingController();
  final TextEditingController parentController = TextEditingController();
  final TextEditingController aliasController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  String? selectedCity;
  String moiType = 'Money';
  DateTime? selectedDate;

  final List<String> cities = [
    'Chennai',
    'Madurai',
    'Coimbatore',
    'Thoothukudi',
    'Tirunelveli',
    'Trichy',
  ];

  Future<void> chooseDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Widget buildTextField(
    String label,
    TextEditingController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 7),
        SizedBox(
          height: 43,
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: label,
              hintStyle: const TextStyle(fontSize: 12),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 10,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: const BorderSide(color: Colors.grey),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildCityDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'City / Village',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 7),
        SizedBox(
          height: 43,
          child: DropdownButtonFormField<String>(
            value: selectedCity,
            hint: const Text(
              'City / Village',
              style: TextStyle(fontSize: 12),
            ),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: const BorderSide(color: Colors.grey),
              ),
            ),
            icon: Image.asset(
              'assets/images/down_arrow.png',
              width: 18,
              height: 18,
            ),
            items: cities.map((city) {
              return DropdownMenuItem(
                value: city,
                child: Text(
                  city,
                  style: const TextStyle(fontSize: 12),
                ),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                selectedCity = value;
              });
            },
          ),
        ),
      ],
    );
  }

  Widget buildDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Date',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 7),
        InkWell(
          onTap: chooseDate,
          child: Container(
            height: 43,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    selectedDate == null
                        ? 'Date'
                        : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                Image.asset(
                  'assets/images/calendar_icon.png',
                  width: 18,
                  height: 18,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget buildMoiType() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Moi Type',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 5),
        Wrap(
          spacing: 12,
          children: ['Money', 'Things', 'Both'].map((type) {
            return SizedBox(
              width: 82,
              child: RadioListTile<String>(
                contentPadding: EdgeInsets.zero,
                dense: true,
                visualDensity: VisualDensity.compact,
                activeColor: maroon,
                title: Text(
                  type,
                  style: const TextStyle(fontSize: 12),
                ),
                value: type,
                groupValue: moiType,
                onChanged: (value) {
                  setState(() {
                    moiType = value!;
                  });
                },
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget buildUploadImage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Upload Image',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 7),
        Container(
          width: 65,
          height: 55,
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey,
              style: BorderStyle.solid,
            ),
          ),
          child: const Icon(
            Icons.add,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    parentController.dispose();
    aliasController.dispose();
    mobileController.dispose();
    amountController.dispose();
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
          'Add Collection',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTextField('Name', nameController),
            const SizedBox(height: 14),
            buildTextField('Parent/Husband Name', parentController),
            const SizedBox(height: 14),
            buildTextField('Alias / Pet Name', aliasController),
            const SizedBox(height: 14),
            buildCityDropdown(),
            const SizedBox(height: 14),
            buildTextField('Mobile Number', mobileController),
            const SizedBox(height: 14),
            buildDateField(),
            const SizedBox(height: 14),
            buildMoiType(),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (moiType == 'Money' || moiType == 'Both')
                  Expanded(
                    child: buildTextField(
                      'Amount',
                      amountController,
                    ),
                  ),
                if (moiType == 'Both')
                  const SizedBox(width: 18),
                if (moiType == 'Things' || moiType == 'Both')
                  Expanded(
                    child: buildUploadImage(),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
