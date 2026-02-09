import 'package:chat/core/theme/my_them.dart';
import 'package:flutter/material.dart';

void snackBar( BuildContext context,String message) {
    ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      key: UniqueKey(),
      backgroundColor: AppTheme.light,
      padding: const EdgeInsets.all(5),
      dismissDirection: DismissDirection.up,
      content: Text(message,
      style: const TextStyle(color: AppTheme.primary),
      ),
    ),
  );
}