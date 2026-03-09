import 'package:flutter/material.dart';
import '../../design/glass_card.dart';

class VitalsInputWidget extends StatelessWidget {
  final List<String> requestedFields;

  const VitalsInputWidget({super.key, required this.requestedFields});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Vitals Assessment",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          // Dynamically render only the fields the AI asked for
          if (requestedFields.contains('bp')) _buildGlassTextField("Blood Pressure (mmHg)", Icons.favorite_border),
          if (requestedFields.contains('hr')) _buildGlassTextField("Heart Rate (BPM)", Icons.monitor_heart),
          if (requestedFields.contains('temp')) _buildGlassTextField("Temperature (°F)", Icons.thermostat),
          if (requestedFields.contains('spo2')) _buildGlassTextField("SpO2 (%)", Icons.air),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.tealAccent.withOpacity(0.8),
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                // TODO: Send data back to the Agent Memory
              },
              child: const Text("Submit Vitals"),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildGlassTextField(String hint, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextField(
        style: const TextStyle(color: Colors.white),
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.white70),
          hintText: hint,
          hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
          filled: true,
          fillColor: Colors.black.withOpacity(0.2),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}