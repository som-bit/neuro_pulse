// import 'package:flutter/material.dart';

// /// A function that takes a JSON map and returns a Widget.
// typedef WidgetBuilder = Widget Function(Map<String, dynamic> properties);

// /// The Registry of all components the AI is allowed to use.
// class WidgetCatalog {
//   static final Map<String, WidgetBuilder> _registry = {
//     // 1. Structural Components
//     'column': (props) => _buildColumn(props),
//     'row': (props) => _buildRow(props),
//     'card': (props) => _buildCard(props),
    
//     // 2. Text & Info
//     'text': (props) => Text(
//       props['content'] ?? '',
//       style: TextStyle(
//         fontSize: (props['size'] ?? 14).toDouble(),
//         fontWeight: props['bold'] == true ? FontWeight.bold : FontWeight.normal,
//       ),
//     ),
    
//     // 3. Clinical Inputs (The "Special Sauce")
//     'vitals_input': (props) => _buildVitalsInput(props),
//     'symptom_selector': (props) => _buildSymptomSelector(props),
//   };

//   /// The Factory Method: Turns JSON into UI
//   static Widget build(Map<String, dynamic> json) {
//     final type = json['type'];
//     final builder = _registry[type];

//     if (builder == null) {
//       // Fallback for "Hallucinations" (AI asks for a widget we don't have)
//       return Container(
//         padding: const EdgeInsets.all(8),
//         color: Colors.red.withOpacity(0.1),
//         child: Text('⚠️ Unknown Widget: $type', style: const TextStyle(color: Colors.red)),
//       );
//     }

//     try {
//       return builder(json);
//     } catch (e) {
//       return Text('❌ Error rendering $type: $e');
//     }
//   }

//   // --- Builder Helpers ---

//   static Widget _buildColumn(Map<String, dynamic> props) {
//     final childrenRaw = props['children'] as List<dynamic>? ?? [];
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: childrenRaw
//           .map((c) => build(c as Map<String, dynamic>))
//           .toList(),
//     );
//   }

//   static Widget _buildRow(Map<String, dynamic> props) {
//     final childrenRaw = props['children'] as List<dynamic>? ?? [];
//     return Row(
//       children: childrenRaw
//           .map((c) => Expanded(child: build(c as Map<String, dynamic>)))
//           .toList(),
//     );
//   }

//   static Widget _buildCard(Map<String, dynamic> props) {
//     return Card(
//       elevation: 2,
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: build(props['child'] ?? {'type': 'text', 'content': 'Empty Card'}),
//       ),
//     );
//   }

//   // --- Clinical Widgets (Placeholders for now) ---
  
//   static Widget _buildVitalsInput(Map<String, dynamic> props) {
//     final fields = List<String>.from(props['fields'] ?? ['bp', 'hr']);
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text('Record Vitals', style: TextStyle(fontWeight: FontWeight.bold)),
//         const SizedBox(height: 8),
//         ...fields.map((f) => TextField(
//           decoration: InputDecoration(
//             labelText: f.toUpperCase(),
//             border: const OutlineInputBorder(),
//             isDense: true,
//           ),
//           keyboardType: TextInputType.number,
//         )).toList(),
//       ],
//     );
//   }

//   static Widget _buildSymptomSelector(Map<String, dynamic> props) {
//     return Wrap(
//       spacing: 8,
//       children: [
//         ActionChip(label: const Text('Fever'), onPressed: () {}),
//         ActionChip(label: const Text('Cough'), onPressed: () {}),
//         ActionChip(label: const Text('Fatigue'), onPressed: () {}),
//       ],
//     );
//   }
// }






import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'widgets/vitals_input.dart';

/// The central parser that translates AI JSON requests into native Flutter Widgets.
class WidgetCatalog {
  
  /// Recursively builds widgets based on the JSON schema.
  static Widget buildFromSchema(Map<String, dynamic> schema) {
    final String type = schema['type'] ?? 'unknown';

    try {
      switch (type) {
        // --- LAYOUT WIDGETS ---
        case 'card':
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: buildFromSchema(schema['child']),
          );
        
        case 'column':
          final children = (schema['children'] as List)
              .map((childSchema) => buildFromSchema(childSchema))
              .toList();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: children,
          );

        case 'text':
          return Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              schema['content'] ?? '',
              style: TextStyle(
                color: Colors.white,
                fontSize: (schema['size'] ?? 14).toDouble(),
                fontWeight: schema['bold'] == true ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          );

        // --- MEDICAL GEN-UI WIDGETS ---
        case 'vitals_input':
          final fields = List<String>.from(schema['fields'] ?? ['bp', 'hr', 'temp']);
          return VitalsInputWidget(requestedFields: fields);
        
        case 'symptom_selector':
          // Placeholder for your vast symptom chip selector
          return const Text("💊 Symptom Selector UI goes here...", style: TextStyle(color: Colors.white70));

        // --- FALLBACK ---
        default:
          debugPrint("⚠️ [WidgetCatalog] Unknown widget type requested: $type");
          return _buildErrorWidget("Unsupported UI Component: $type");
      }
    } catch (e) {
      debugPrint("❌ [WidgetCatalog] Failed to parse schema: $e");
      return _buildErrorWidget("UI Generation Error");
    }
  }

  static Widget _buildErrorWidget(String message) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.redAccent.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.redAccent, width: 1),
      ),
      child: Text(
        message,
        style: const TextStyle(color: Colors.redAccent, fontSize: 12),
      ),
    );
  }
}


