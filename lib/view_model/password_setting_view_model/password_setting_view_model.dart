import 'package:task/export.dart';


class PasswordSettingViewModel extends GetxController {
  final formKey = GlobalKey<FormState>();
  final password = TextEditingController();
  final newPassword = TextEditingController();
  final confirmPassword = TextEditingController();

  var isFormValid = false;


  void validateForm() {
    isFormValid = formKey.currentState?.validate() ?? false;
    update();
  }

  @override
  void onClose() {
    password.dispose();
    newPassword.dispose();
    confirmPassword.dispose();
    super.onClose();
  }
}