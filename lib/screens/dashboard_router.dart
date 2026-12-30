import 'package:flutter/material.dart';
import 'admin_dashboard.dart';
import 'college_dashboard.dart';
import 'coordinator_dashboard.dart';
import 'login_screen.dart';
import 'player_dashboard.dart';

/// Returns the dashboard that belongs to the logged-in role.
Widget dashboardForRole(String role, String username) {
  switch (role) {
    case 'ADMIN':
      return AdminDashboard(username: username);
    case 'COLLEGE':
      return CollegeDashboard(username: username);
    case 'COORDINATOR':
      return CoordinatorDashboard(username: username);
    case 'PLAYER':
      return PlayerDashboard(username: username);
    default:
      return const LoginScreen();
  }
}