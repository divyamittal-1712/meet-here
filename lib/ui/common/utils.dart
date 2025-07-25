
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void pushPage({
  required BuildContext context,
  required Widget page,
  VoidCallback? onReturn,
}) {
  Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => page))
      .then((_) {
    if (onReturn != null) {
      onReturn();
    }
  });
}


void pushReplacementPage({
  required BuildContext context,
  required Widget page,
}) {
  Navigator.of(context).pushReplacement(
    MaterialPageRoute(builder: (_) => page),
  );
}