
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class BasicInfoController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final idController = TextEditingController(text: "Aqsa");
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final nameController = TextEditingController();
  final instaController = TextEditingController();
  final linkController = TextEditingController();

  final phoneFormatter = MaskTextInputFormatter(
    mask: '###-###-####',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  bool isFormValid = false;
  void validateForm() {
    isFormValid = formKey.currentState?.validate() ?? false;
    update();
  }
}
