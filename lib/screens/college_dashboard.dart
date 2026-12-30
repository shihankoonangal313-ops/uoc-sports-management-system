import 'package:flutter/material.dart';
import '../widgets/dashboard_shell.dart';
import '../widgets/dashboard_widgets.dart';

class CollegeDashboard extends StatelessWidget {
  final String username;
  const CollegeDashboard({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return DashboardShell(
      roleLabel: 'College',
      username: username,
      items: [
        DashboardMenuItem(Icons.dashboard, 'Dashboard',
            (_) => _CollegeOverview(username: username)),
        DashboardMenuItem(Icons.people, 'My Players',
            (_) => const PlaceholderPage(title: 'My Players')),
        DashboardMenuItem(Icons.emoji_events, 'Events',
            (_) => const PlaceholderPage(title: 'Events')),
        DashboardMenuItem(Icons.assignment_turned_in, 'Registrations',
            (_) => const PlaceholderPage(title: 'My Registrations')),
        DashboardMenuItem(Icons.support_agent, 'Complaints & Requests',
            (_) => const PlaceholderPage(title: 'Complaints & Requests')),
        DashboardMenuItem(Icons.gavel, 'Ban Clearance',
            (_) => const PlaceholderPage(title: 'Ban Clearance')),
        DashboardMenuItem(Icons.scoreboard, 'Results',
            (_) => const PlaceholderPage(title: 'Results')),
      ],
    );
  }
}

class _CollegeOverview extends StatelessWidget {
  final String username;
  const _CollegeOverview({required this.username});

  @override
  Widget build(BuildContext context) {
    return PagePad(
      children: [
        PageHeader(
          title: 'Welcome, $username',
          subtitle: 'Your college sports overview',
        ),
        const StatGrid(
          cards: [
            StatCard(
              icon: Icons.people,
              label: 'My Players',
              value: '48',
              color: Color(0xFF3B82F6),
            ),
            StatCard(
              icon: Icons.hourglass_top,
              label: 'Pending Approvals',
              value: '6',
              color: Colors.orange,
            ),
            StatCard(
              icon: Icons.emoji_events,
              label: 'Events Registered',
              value: '3',
              color: Colors.green,
            ),
            StatCard(
              icon: Icons.support_agent,
              label: 'Open Requests',
              value: '1',
              color: Colors.purple,
            ),
          ],
        ),
        const SizedBox(height: 16),
        const TwoColumn(
          left: DashboardPanel(
            title: 'Available Events',
            child: Column(
              children: [
                InfoRow(
                  icon: Icons.emoji_events,
                  title: 'Inter-College Football',
                  subtitle: 'Registration closes Jan 10, 2027',
                  trailing: StatusBadge('Open'),
                ),
                InfoRow(
                  icon: Icons.emoji_events,
                  title: 'Athletics Meet',
                  subtitle: 'Registration opens Jan 20, 2027',
                  trailing: StatusBadge('Upcoming'),
                ),
                InfoRow(
                  icon: Icons.emoji_events,
                  title: 'Basketball Championship',
                  subtitle: 'Registration closed',
                  trailing: StatusBadge('Closed'),
                ),
              ],
            ),
          ),
          right: DashboardPanel(
            title: 'Recent Players',
            child: Column(
              children: [
                InfoRow(
                  icon: Icons.person,
                  title: 'Arun M',
                  subtitle: 'BA English • Sem 3',
                  trailing: StatusBadge('Active'),
                ),
                InfoRow(
                  icon: Icons.person,
                  title: 'Fahad K',
                  subtitle: 'BSc Physics • Sem 5',
                  trailing: StatusBadge('Pending'),
                ),
                InfoRow(
                  icon: Icons.person,
                  title: 'Nikhil S',
                  subtitle: 'B.Com • Sem 2',
                  trailing: StatusBadge('Inactive'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}