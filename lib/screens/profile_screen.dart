import 'package:flutter/material.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/option_chip.dart';
import '../../widgets/custom_textfield.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String? selectedTime;

  bool orderUpdates = false;
  bool restockAlerts = false;
  bool seasonalOffers = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      },
                      child: const Icon(Icons.arrow_back),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        "Set up your profile",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      )
                  ],
              ),

              const SizedBox(height: 20),

              const Text("YOUR NAME",
                  style: TextStyle(fontWeight: FontWeight.bold)),

              const SizedBox(height: 6),

              CustomTextField(
                hint: "Enter your full name",
                ),
              

              const SizedBox(height: 5),

              const Text(
                "Used on invoices and delivery labels",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),

              const SizedBox(height: 20),

              const Text("DELIVERY ADDRESS",
                  style: TextStyle(fontWeight: FontWeight.bold)),

              const SizedBox(height: 6),

              CustomTextField(
                hint: "Search address...",
                ),

              const SizedBox(height: 20),


              const Text("Delivery time preference"),

              const SizedBox(height: 10),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  OptionChip(
                    text: "Morning 6–10am",
                    isSelected: selectedTime == "morning",
                    onTap: () => setState(() => selectedTime = "morning"),
                  ),
                  OptionChip(
                    text: "Afternoon 12–4pm",
                    isSelected: selectedTime == "afternoon",
                    onTap: () => setState(() => selectedTime = "afternoon"),
                  ),
                  OptionChip(
                    text: "Evening 5–9pm",
                    isSelected: selectedTime == "evening",
                    onTap: () => setState(() => selectedTime = "evening"),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              const Text("NOTIFICATIONS",
                  style: TextStyle(fontWeight: FontWeight.bold)),

              const SizedBox(height: 10),

              notificationTile(
                "Order status updates",
                "Receive live tracking and status alerts",
                orderUpdates,
                (val) => setState(() => orderUpdates = val),
              ),

              notificationTile(
                "Restock alerts",
                "Know when items in your list are back",
                restockAlerts,
                (val) => setState(() => restockAlerts = val),
              ),

              notificationTile(
                "Seasonal offers",
                "Get notified about special discounts",
                seasonalOffers,
                (val) => setState(() => seasonalOffers = val),
              ),


              const Spacer(),

              CustomButton(
                text: "Save & continue",
                onTap: () {},
              ),

              const SizedBox(height: 10),

            ],
          ),
        ),
      ),
    );
  }

  Widget locationChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFE8E6D9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text),
    );
  }


  Widget notificationTile(
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
  ) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title),
              Text(
                subtitle,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
        Checkbox(
          value: value,
          onChanged: (val) => onChanged(val!),
        )
      ],
    );
  }
}