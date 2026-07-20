import 'package:flutter/material.dart';

class AppRoutes {
  AppRoutes._();

  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const signUp = '/sign-up';
  static const login = '/login';
  static const home = '/home';
  static const submitStep1 = '/submit-step1';
  static const submitStep2 = '/submit-step2';
  static const submitStep3 = '/submit-step3';
  static const submitSuccess = '/submit-success';
  static const myComplaints = '/my-complaints';
  static const complaintDetail = '/complaint-detail';
  static const notifications = '/notifications';
  static const feedback = '/feedback';
  static const search = '/search';
  static const downloadHistory = '/download-history';
  static const profile = '/profile';
  static const aiChat = '/ai-chat';

  static const roleSelect = '/role-select';

  static const labourLogin = '/labour/login';
  static const labourOtp = '/labour/otp';
  static const labourSkillSelection = '/labour/skill-selection';
  static const labourHome = '/labour/home';
  static const labourNewTaskAlert = '/labour/new-task-alert';
  static const labourTaskDetail = '/labour/task-detail';
  static const labourMap = '/labour/map';
  static const labourUpdateStatus = '/labour/update-status';
  static const labourProfile = '/labour/profile';
}

/// Pops back if there's somewhere to pop to (normal drill-in flow); otherwise
/// replaces the current route with [fallbackRoute] — needed when the screen
/// was reached via a route that cleared or replaced its predecessor (e.g. a
/// bottom-nav tab switch), so there's nothing left on the stack to pop to.
void navigateBack(BuildContext context, String fallbackRoute) {
  final navigator = Navigator.of(context);
  if (navigator.canPop()) {
    navigator.pop();
  } else {
    navigator.pushReplacementNamed(fallbackRoute);
  }
}
