import 'package:flutter/material.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({Key? key}) : super(key: key);

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  String? gender;
  String? age;
  String? weight;
  String? height;
  String dietaryPreference = "";
  List<String> selectedConditions = [];

  void _goBackToSignUp() {
    Navigator.pushReplacementNamed(context, '/register'); // ✅ Go to signup
  }

  void _continueToHome() {
    if (_formKey.currentState!.validate() &&
        gender != null &&
        dietaryPreference.isNotEmpty) {
      Navigator.pushReplacementNamed(context, '/home'); // ✅ Go to home
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please complete all fields before continuing."),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6FAF9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: _goBackToSignUp,
        ),
        title: const Text(
          "Healthy Waves",
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Row(
              children: [
                Icon(Icons.favorite_border, color: Color(0xFF78B9B5)),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Tell us about your health\nWe'll tailor nutrition and meals based on your profile.",
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // ✅ Inner box
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Basic Information
                    const Text(
                      "Basic Information",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(
                              labelText: "Age",
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: TextInputType.number,
                            validator: (val) =>
                                val == null || val.isEmpty ? "Required" : null,
                            onChanged: (val) => age = val,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            decoration: const InputDecoration(
                              labelText: "Gender",
                              border: OutlineInputBorder(),
                            ),
                            items: ["Male", "Female", "Other"]
                                .map((e) => DropdownMenuItem(
                                      value: e,
                                      child: Text(e),
                                    ))
                                .toList(),
                            validator: (val) =>
                                val == null ? "Required" : null,
                            onChanged: (val) => gender = val,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(
                              labelText: "Weight (kg)",
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: TextInputType.number,
                            validator: (val) =>
                                val == null || val.isEmpty ? "Required" : null,
                            onChanged: (val) => weight = val,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(
                              labelText: "Height (cm)",
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: TextInputType.number,
                            validator: (val) =>
                                val == null || val.isEmpty ? "Required" : null,
                            onChanged: (val) => height = val,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Dietary Preference
                    const Text(
                      "Dietary Preference",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      children: [
                        _buildDietChip("Vegetarian"),
                        _buildDietChip("Non-vegetarian"),
                        _buildDietChip("Vegan"),
                      ],
                    ),
                    if (dietaryPreference.isEmpty)
                      const Padding(
                        padding: EdgeInsets.only(top: 6),
                        child: Text(
                          "Please select a dietary preference",
                          style: TextStyle(color: Colors.red, fontSize: 13),
                        ),
                      ),

                    const SizedBox(height: 24),

                    // Medical Conditions
                    const Text(
                      "Medical Conditions",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      children: [
                        _buildConditionChip("Normal (No known condition)"),
                        _buildConditionChip("Diabetes"),
                        _buildConditionChip("High Blood Pressure (BP)"),
                        _buildConditionChip("Heart Condition"),
                        _buildConditionChip("Thyroid"),
                        _buildConditionChip("PCOS/PCOD"),
                        _buildConditionChip("Cholesterol (High LDL)"),
                        _buildConditionChip("Asthma"),
                        _buildConditionChip("Kidney Issues"),
                      ],
                    ),

                    const SizedBox(height: 32),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: _continueToHome,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF78B9B5),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 28, vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Continue →",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDietChip(String option) {
    return ChoiceChip(
      label: Text(option),
      selected: dietaryPreference == option,
      selectedColor: const Color(0xFF78B9B5).withOpacity(0.2),
      checkmarkColor: const Color(0xFF78B9B5),
      onSelected: (_) {
        setState(() => dietaryPreference = option);
      },
    );
  }

  Widget _buildConditionChip(String condition) {
    final isSelected = selectedConditions.contains(condition);
    return ChoiceChip(
      label: Text(condition),
      selected: isSelected,
      selectedColor: const Color(0xFF78B9B5).withOpacity(0.2),
      checkmarkColor: const Color(0xFF78B9B5),
      onSelected: (_) {
        setState(() {
          isSelected
              ? selectedConditions.remove(condition)
              : selectedConditions.add(condition);
        });
      },
    );
  }
}
