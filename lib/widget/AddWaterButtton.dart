import 'package:flutter/material.dart';

class AddWaterButton extends StatelessWidget {
  final int amount;
  IconData? icon;
  final VoidCallback onClick;
  AddWaterButton({
    super.key,
    required this.amount,
    required this.onClick,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            shape: const LinearBorder(),
            backgroundColor: Colors.blueAccent,
          ),
          onPressed: onClick,
          label: Text(
            '+${amount}LTR',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          icon: Icon(icon ?? Icons.water_drop),
        ),
      ),
    );
  }
}
