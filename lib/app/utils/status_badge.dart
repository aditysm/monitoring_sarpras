import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  Color _getColor() {
    switch (status.toLowerCase()) {
      case "tersedia":
        return Colors.green;
      case "dipinjam":
        return Colors.orange;
      case "maintenance":
        return Colors.blue;
      case "dihapus":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _getText() {
    switch (status.toLowerCase()) {
      case "tersedia":
        return "Tersedia";
      case "dipinjam":
        return "Dipinjam";
      case "maintenance":
        return "Maintenance";
      case "dihapus":
        return "Dihapus";
      default:
        return status;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getColor();
    final text = _getText();

    return Align(
      alignment: Alignment.topRight,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Text(
          text.toUpperCase(),
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
