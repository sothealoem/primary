import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:baby_shake/core/core.dart';
import 'package:baby_shake/flavor/flavor.dart';
import 'package:baby_shake/models/models.dart';
import 'package:baby_shake/routes.dart';

class UserRepository {
  UserRepository._() {
    _context = Get.context;
    _checkDeviceType();
  }

  static final UserRepository _instance = UserRepository._();
  static UserRepository get shared => _instance;

  final String _telegram = 'toroexpress';
  String get telegram => _telegram.replaceAll('@', '');

  final String _phoneNumber = '098 970 960';
  String get phoneNumber => _phoneNumber.replaceAll('@', '');

  late ProfileModel _profile;
  ProfileModel get profile => _profile;

  Future<void> logout() async {
    SharedPreferencesManager.remove(Credential.token.name);
    AppConfig.shared.isDeliveryTapOpened = false;
    Get.offAllNamed(Routes.login);
  }

  void setProfile(ProfileModel profile) {
    setUserType(profile.type);
    _profile = profile;
  }

  bool _isDriver = false;
  bool get isDriver => _isDriver;
  void setUserType(String value) {
    switch (value) {
      case 'parent':
        _isDriver = true;
        break;
      default:
        _isDriver = false;
    }
  }

  bool _isTablet = false;
  bool get isTablet => _isTablet;

  BuildContext? _context;
  BuildContext? get context => _context;

  void _checkDeviceType() {
    _isTablet = context!.isTablet;
  }
}
