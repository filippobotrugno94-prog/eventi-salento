import 'package:flutter/material.dart';

class EventCategory {
  const EventCategory({
    required this.name,
    required this.icon,
    required this.color,
  });

  final String name;
  final IconData icon;
  final Color color;
}
