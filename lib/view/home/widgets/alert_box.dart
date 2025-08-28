import 'dart:ui';

import 'package:flutter/material.dart';

Widget alertBox(BuildContext context) {
  return AlertDialog(
    title: const Text(
      'Confirm Logout',
      style: TextStyle(fontWeight: FontWeight.bold),
    ),
    content: const Text('Are you sure you want to logout?'),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(false),
        child: const Text('No', style: TextStyle(color: Colors.grey)),
      ),
      TextButton(
        onPressed: () => Navigator.of(context).pop(true),
        child: const Text('Yes', style: TextStyle(color: Colors.red)),
      ),
    ],
  );
}
