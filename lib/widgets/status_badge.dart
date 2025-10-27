import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  final String status;
  const StatusBadge(this.status, {super.key});

  Color _color() {
    switch (status) {
      case 'checked_in':
        return Colors.green;
      case 'checked_out':
        return Colors.grey;
      case 'reserved':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
          color: _color().withOpacity(0.12),
          borderRadius: BorderRadius.circular(12)),
      child: Text(status.replaceAll('_', ' ').toUpperCase(),
          style: TextStyle(
              color: _color(), fontSize: 12, fontWeight: FontWeight.bold)),
    );
  }
}
