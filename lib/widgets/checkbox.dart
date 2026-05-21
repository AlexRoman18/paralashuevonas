import 'package:flutter/material.dart';

class CheckboxScreen extends StatefulWidget {
  const CheckboxScreen({super.key});

  @override
  State<CheckboxScreen> createState() => _CheckboxScreenState();
}

class _CheckboxScreenState extends State<CheckboxScreen> {
  bool checkbox1 = false;
  bool checkbox2 = false;

  Widget customCheckbox(bool value, Function(bool?) onChanged) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Checkbox(
          value: value,
          checkColor: Colors.white,
          fillColor: WidgetStateProperty.resolveWith((states) {
            return value ? Colors.green : Colors.red;
          }),
          onChanged: onChanged,
        ),

        const SizedBox(width: 10),

        Text(
          value ? 'Aceptado' : 'No aceptado',
          style: TextStyle(
            fontSize: 18,
            color: value ? Colors.green : Colors.red,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkboxes')),

      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),

          decoration: BoxDecoration(
            border: Border.all(color: Colors.black12),
            borderRadius: BorderRadius.circular(12),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              customCheckbox(checkbox1, (value) {
                setState(() {
                  checkbox1 = value!;
                });
              }),

              const SizedBox(height: 20),

              customCheckbox(checkbox2, (value) {
                setState(() {
                  checkbox2 = value!;
                });
              }),
            ],
          ),
        ),
      ),
    );
  }
}