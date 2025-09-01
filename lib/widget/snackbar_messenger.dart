import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void snakbar(BuildContext context, String tittle) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tittle)));
}
