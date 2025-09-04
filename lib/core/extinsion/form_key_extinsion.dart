import 'package:flutter/material.dart';

extension FormKeyExtinsion on GlobalKey<FormState> {
  bool isValid() {
    return this.currentState?.validate() ?? false;
  }
}
