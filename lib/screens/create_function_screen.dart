
import 'package:flutter/material.dart';

class CreateFunctionScreen extends StatefulWidget {
  const CreateFunctionScreen({super.key});

  @override
  State<CreateFunctionScreen> createState() =>
      _CreateFunctionScreenState();
}

class _CreateFunctionScreenState
    extends State<CreateFunctionScreen> {
  final Color maroon = const Color(0xFF982044);

  final formKey = GlobalKey<FormState>();

  final functionController = TextEditingController();
  final dateController = TextEditingController();
  final venueController = TextEditingController();

  String? selectedCity;

  final List<String> cities = [
    'Chennai',
    'Madurai',
    'Coimbatore',
    'Thoothukudi',
    'Tirunelveli',
    'Trichy',
    'Salem',
    'Other',
  ];

  @override
  void dispose() {
    functionController.dispose();
    dateController.dispose();
    venueController.dispose();
    super.dispose();
  }

  Future<void> selectDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (pickedDate != null) {
      setState(() {
        dateController.text =
            '${pickedDate.day.toString().padLeft(2, '0')}/'
            '${pickedDate.month.toString().padLeft(2, '0')}/'
            '${pickedDate.year}';
      });
    }
  }

  InputDecoration fieldDecoration({
    required String hint,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontSize: 12,
        color: Colors.black54,
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 15,
      ),
      suffixIcon: suffixIcon,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: Color(0xFFDCDCDC)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide(color: maroon),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: Colors.red),
      ),
    );
  }

  Widget fieldTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: maroon,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Image.asset(
            'assets/images/back_arrow_icon.png',
            width: 22,
            height: 22,
          ),
        ),
        title: const Text(
          'Create a Function',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 20, 22, 25),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              // FUNCTION NAME
              fieldTitle('Function Name'),
              TextFormField(
                controller: functionController,
                decoration: fieldDecoration(
                  hint: 'Function Name',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter function name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // DATE
              fieldTitle('Date'),
              TextFormField(
                controller: dateController,
                readOnly: true,
                onTap: selectDate,
                decoration: fieldDecoration(
                  hint: 'Date',
                  suffixIcon: Padding(
                    padding: const EdgeInsets.all(13),
                    child: Image.asset(
                      'assets/images/calendar_icon.png',
                      width: 20,
                      height: 20,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Select date';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // VENUE
              fieldTitle('Venue'),
              TextFormField(
                controller: venueController,
                decoration: fieldDecoration(
                  hint: 'Venue',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter venue';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // CITY / VILLAGE
              fieldTitle('City / Village'),
              DropdownButtonFormField<String>(
                value: selectedCity,
                decoration: fieldDecoration(
                  hint: 'City / Village',
                  suffixIcon: Padding(
                    padding: const EdgeInsets.all(13),
                    child: Image.asset(
                      'assets/images/down_arrow.png',
                      width: 18,
                      height: 18,
                    ),
                  ),
                ),
                icon: const SizedBox.shrink(),
                items: cities.map((city) {
                  return DropdownMenuItem<String>(
                    value: city,
                    child: Text(
                      city,
                      style: const TextStyle(fontSize: 13),
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCity = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Select city or village';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 35),

              // SUBMIT BUTTON
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: maroon,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Function details submitted successfully',
                          ),
                        ),
                      );
                    }
                  },
                  child: const Text(
                    'SUBMIT',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
