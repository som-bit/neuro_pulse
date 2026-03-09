import 'package:flutter/material.dart';
import '../../design/glass_card.dart';

class SymptomSelectorWidget extends StatefulWidget {
  const SymptomSelectorWidget({super.key});

  @override
  State<SymptomSelectorWidget> createState() => _SymptomSelectorWidgetState();
}

class _SymptomSelectorWidgetState extends State<SymptomSelectorWidget> {
  final List<String> _symptoms = ["Fever", "Nausea", "Headache", "Fatigue", "Chills", "Muscle Ache"];
  final Set<String> _selected = {};

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Select Observed Symptoms",
            style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: _symptoms.map((symptom) {
              final isSelected = _selected.contains(symptom);
              return ChoiceChip(
                label: Text(symptom),
                selected: isSelected,
                selectedColor: Colors.tealAccent.withOpacity(0.4),
                backgroundColor: Colors.black.withOpacity(0.2),
                labelStyle: TextStyle(color: isSelected ? Colors.tealAccent : Colors.white70),
                side: BorderSide(color: isSelected ? Colors.tealAccent : Colors.white24),
                onSelected: (selected) {
                  setState(() {
                    selected ? _selected.add(symptom) : _selected.remove(symptom);
                  });
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}