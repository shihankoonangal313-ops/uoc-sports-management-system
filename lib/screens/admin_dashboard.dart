import 'package:flutter/material.dart';
import '../widgets/dashboard_shell.dart';
import '../widgets/dashboard_widgets.dart';

class AdminDashboard extends StatelessWidget {
  final String username;
  const AdminDashboard({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return DashboardShell(
      roleLabel: 'Admin',
      username: username,
      items: [
        DashboardMenuItem(Icons.dashboard, 'Dashboard',
            (_) => _AdminOverview(username: username)),
        DashboardMenuItem(Icons.school, 'Colleges',
            (_) => const PlaceholderPage(title: 'Colleges')),
        DashboardMenuItem(Icons.how_to_reg, 'Players',
            (_) => const PlaceholderPage(title: 'Players')),
        DashboardMenuItem(Icons.emoji_events, 'Events',
            (_) => const PlaceholderPage(title: 'Events')),
        DashboardMenuItem(Icons.groups, 'Coordinators',
            (_) => const PlaceholderPage(title: 'Coordinators')),
        DashboardMenuItem(Icons.gavel, 'Bans & Clearance',
            (_) => const PlaceholderPage(title: 'Bans & Clearance')),
        DashboardMenuItem(Icons.support_agent, 'Complaints',
            (_) => const PlaceholderPage(title: 'Complaints & Requests')),
        DashboardMenuItem(Icons.scoreboard, 'Results',
            (_) => const PlaceholderPage(title: 'Results')),
        DashboardMenuItem(Icons.workspace_premium, 'Certificates',
            (_) => const PlaceholderPage(title: 'Certificates')),
      ],
    );
  }
}

class _AdminOverview extends StatelessWidget {
  final String username;
  const _AdminOverview({required this.username});

  @override
  Widget build(BuildContext context) {
    return PagePad(
      children: [
        PageHeader(
          title: 'Welcome, $username',
          subtitle: 'University-level overview',
        ),
        const StatGrid(
          cards: [
            StatCard(
              icon: Icons.school,
              label: 'Pending Colleges',
              value: '4',
              color: Colors.orange,
            ),
            StatCard(
              icon: Icons.how_to_reg,
              label: 'Pending Players',
              value: '18',
              color: Color(0xFF3B82F6),
            ),
            StatCard(
              icon: Icons.support_agent,
              label: 'Open Complaints',
              value: '5',
              color: Colors.red,
            ),
            StatCard(
              icon: Icons.gavel,
              label: 'Clearance Requests',
              value: '2',
              color: Colors.purple,
            ),
          ],
        ),
        const SizedBox(height: 16),
        const TwoColumn(
          left: DashboardPanel(
            title: 'Pending College Registrations',
            child: Column(
              children: [
                InfoRow(
                  icon: Icons.school,
                  title: 'Malabar Arts & Science College',
                  subtitle: 'Kozhikode',
                  trailing: StatusBadge('Pending'),
                ),
                InfoRow(
                  icon: Icons.school,
                  title: 'Wayanad Institute of Science',
                  subtitle: 'Wayanad',
                  trailing: StatusBadge('Pending'),
                ),
                InfoRow(
                  icon: Icons.school,
                  title: 'Thrissur City College',
                  subtitle: 'Thrissur',
                  trailing: StatusBadge('Pending'),
                ),
              ],
            ),
          ),
          right: DashboardPanel(
            title: 'Recent Complaints & Requests',
            child: Column(
              children: [
                InfoRow(
                  icon: Icons.gavel,
                  title: 'Ban clearance request',
                  subtitle: 'Malabar Arts & Science College',
                  trailing: StatusBadge('Clearance'),
                ),
                InfoRow(
                  icon: Icons.report_problem_outlined,
                  title: 'Venue complaint – Football',
                  subtitle: 'Thrissur City College',
                  trailing: StatusBadge('Complaint'),
                ),
                InfoRow(
                  icon: Icons.help_outline,
                  title: 'Player removal query',
                  subtitle: 'Palakkad Government College',
                  trailing: StatusBadge('Request'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}