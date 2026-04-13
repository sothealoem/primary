import 'package:baby_shake/core/libraries/shared_preferences.dart';
import 'package:baby_shake/core/services/end_points.dart';
import 'package:baby_shake/core/utils/exception_manager.dart';
import 'package:baby_shake/flavor/app_config.dart';
import 'package:baby_shake/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/services/api_service.dart';
import '../../../core/utils/dialog_manager.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final TextEditingController emailCtl = TextEditingController();
  final TextEditingController passCtl = TextEditingController();

  var isLoading = false.obs;
  var isPassVisible = true.obs;

  var emailError = RxnString();
  var passwordError = RxnString();
  @override
  void onClose() {
    emailCtl.dispose();
    passCtl.dispose();
    super.onClose();
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;

    final String username = emailCtl.text.trim();
    final String password = passCtl.text.trim();

    try {
      isLoading.value = true;
      final res = await Get.find<ApiService>().post(EndPoints.login, {
        "username": username,
        "password": password,
      }, isShowLoading: true);

      final response = res.data;

      /// ✅ check success
      if (response['success'] != true) {
        DialogManager.showDialog(
          title: "Login Failed",
          subTitle: response['message'] ?? "Unknown error",
        );
        return;
      }

      final data = response['data'];
      if (data == null) {
        DialogManager.showDialog(
          title: "Error",
          subTitle: "Invalid server response",
        );
        return;
      }

      /// ✅ extract values
      final String token = data['token'] ?? '';
      final String role = (data['role'] ?? '').toLowerCase();

      if (token.isEmpty) {
        DialogManager.showDialog(
          title: "Login Failed",
          subTitle: "Token missing",
        );
        return;
      }

      /// ✅ role check
      List<String> allowedRoles = ['admin', 'teacher', 'parent'];

      if (!allowedRoles.contains(role)) {
        DialogManager.showDialog(
          title: "Permission",
          subTitle: "No permission",
        );
        return;
      }

      /// ✅ save token
      AppConfig.shared.token = token;

      await SharedPreferencesManager.setValue('token', token);
      await SharedPreferencesManager.setValue('username', username);
      await SharedPreferencesManager.setValue('password', password);

      /// ✅ navigate
      Get.offAllNamed(Routes.start);
    } catch (e) {
      if (isClosed) return;
      ExceptionHandler.handleException(e);
    } finally {
      isLoading.value = false;
    }
  }
}
