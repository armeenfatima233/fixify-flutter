import 'package:flutter/material.dart';

import 'routing.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/sign_up_screen.dart';
import '../features/chatbot/screens/ai_chat_screen.dart';
import '../features/complaints/screens/complaint_detail_screen.dart';
import '../features/complaints/screens/download_history_screen.dart';
import '../features/complaints/screens/feedback_screen.dart';
import '../features/complaints/screens/my_complaints_screen.dart';
import '../features/complaints/screens/search_screen.dart';
import '../features/complaints/screens/submit_step1_screen.dart';
import '../features/complaints/screens/submit_step2_screen.dart';
import '../features/complaints/screens/submit_step3_screen.dart';
import '../features/complaints/screens/submit_success_screen.dart';
import '../features/home/screens/home_screen.dart';
import '../features/labour/screens/labour_assigned_jobs_screen.dart';
import '../features/labour/screens/labour_login_screen.dart';
import '../features/labour/screens/labour_map_screen.dart';
import '../features/labour/screens/labour_new_task_alert_screen.dart';
import '../features/labour/screens/labour_otp_screen.dart';
import '../features/labour/screens/labour_profile_screen.dart';
import '../features/labour/screens/labour_skill_selection_screen.dart';
import '../features/labour/screens/labour_task_detail_screen.dart';
import '../features/labour/screens/labour_update_status_screen.dart';
import '../features/notifications/screens/notifications_screen.dart';
import '../features/onboarding/screens/onboarding_screen.dart';
import '../features/profile/screens/profile_screen.dart';
import '../features/role_select/screens/role_select_screen.dart';
import '../features/splash/screens/splash_screen.dart';

final Map<String, WidgetBuilder> appRoutes = {
  AppRoutes.splash: (context) => const SplashScreen(),
  AppRoutes.onboarding: (context) => const OnboardingScreen(),
  AppRoutes.signUp: (context) => const SignUpScreen(),
  AppRoutes.login: (context) => const LoginScreen(),
  AppRoutes.home: (context) => const HomeScreen(),
  AppRoutes.submitStep1: (context) => const SubmitStep1Screen(),
  AppRoutes.submitStep2: (context) => const SubmitStep2Screen(),
  AppRoutes.submitStep3: (context) => const SubmitStep3Screen(),
  AppRoutes.submitSuccess: (context) => const SubmitSuccessScreen(),
  AppRoutes.myComplaints: (context) => const MyComplaintsScreen(),
  AppRoutes.complaintDetail: (context) => const ComplaintDetailScreen(),
  AppRoutes.notifications: (context) => const NotificationsScreen(),
  AppRoutes.feedback: (context) => const FeedbackScreen(),
  AppRoutes.search: (context) => const SearchScreen(),
  AppRoutes.downloadHistory: (context) => const DownloadHistoryScreen(),
  AppRoutes.profile: (context) => const ProfileScreen(),
  AppRoutes.aiChat: (context) => const AiChatScreen(),
  AppRoutes.roleSelect: (context) => const RoleSelectScreen(),
  AppRoutes.labourLogin: (context) => const LabourLoginScreen(),
  AppRoutes.labourOtp: (context) => const LabourOtpScreen(),
  AppRoutes.labourSkillSelection: (context) => const LabourSkillSelectionScreen(),
  AppRoutes.labourHome: (context) => const LabourAssignedJobsScreen(),
  AppRoutes.labourNewTaskAlert: (context) => const LabourNewTaskAlertScreen(),
  AppRoutes.labourTaskDetail: (context) => const LabourTaskDetailScreen(),
  AppRoutes.labourMap: (context) => const LabourMapScreen(),
  AppRoutes.labourUpdateStatus: (context) => const LabourUpdateStatusScreen(),
  AppRoutes.labourProfile: (context) => const LabourProfileScreen(),
};
