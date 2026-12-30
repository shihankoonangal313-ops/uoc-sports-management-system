import 'package:flutter/material.dart';
import '../widgets/dashboard_shell.dart';
import '../widgets/dashboard_widgets.dart';

class CoordinatorDashboard extends StatelessWidget {
  final String username;
  const CoordinatorDashboard({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return DashboardShell(
      roleLabel: 'Coordinator',
      username: username,
      items: [
        DashboardMenuItem(Icons.dashboard, 'Dashboard',
            (_) => _CoordinatorOverview(username: username)),
        DashboardMenuItem(Icons.emoji_events, 'My Events',
            (_) => const PlaceholderPage(title: 'My Events')),
        DashboardMenuItem(Icons.account_tree, 'Fixtures',
            (_) => const PlaceholderPage(title: 'Fixtures')),
        DashboardMenuItem(Icons.place, 'Dates & Venues',
            (_) => const PlaceholderPage(title: 'Dates & Venues')),
        DashboardMenuItem(Icons.scoreboard, 'Results',
            (_) => const PlaceholderPage(title: 'Results')),
      ],
    );
  }
}

class _CoordinatorOverview extends StatelessWidget {
  final String username;
  const _CoordinatorOverview({required this.username});

  @override
  Widget build(BuildContext context) {
    return PagePad(
      children: [
        PageHeader(
          title: 'Welcome, $username',
          subtitle: 'Your assigned events',
        ),
        const StatGrid(
          cards: [
            StatCard(
              icon: Icons.emoji_events,
              label: 'Assigned Events',
              value: '2',
              color: Color(0xFF3B82F6),
            ),
            StatCard(
              icon: Icons.school,
              label: 'Participating Colleges',
              value: '12',
              color: Colors.green,
            ),
            StatCard(
              icon: Icons.account_tree,
              label: 'Fixtures Prepared',
              value: '14',
              color: Colors.purple,
            ),
            StatCard(
              icon: Icons.publish,
              label: 'Results to Publish',
              value: '3',
              color: Colors.orange,
            ),
          ],
        ),
        const SizedBox(height: 16),
        const TwoColumn(
          left: DashboardPanel(
            title: 'Assigned Events',
            child: Column(
              children: [
                InfoRow(
                  icon: Icons.emoji_events,
                  title: 'Inter-College Football',
                  subtitle: 'Jan 15 – Jan 22, 2027',
                  trailing: StatusBadge('Open'),
                ),
                InfoRow(
                  icon: Icons.emoji_events,
                  title: 'Athletics Meet',
                  subtitle: 'Feb 02 – Feb 05, 2027',
                  trailing: StatusBadge('Upcoming'),
                ),
              ],
            ),
          ),
          right: DashboardPanel(
            title: 'Upcoming Fixtures',
            child: Column(
              children: [
                InfoRow(
                  icon: Icons.sports_soccer,
                  title: 'Malabar Arts vs Thrissur City',
                  subtitle: 'Jan 15 • 10:00 AM • Main Ground',
                  trailing: StatusBadge('Draft'),
                ),
                InfoRow(
                  icon: Icons.sports_soccer,
                  title: 'Wayanad Institute vs Palakkad Govt.',
                  subtitle: 'Jan 15 • 02:00 PM • Main Ground',
                  trailing: StatusBadge('Draft'),
                ),
              ],
            ),
          ),
        ),
     ],
    );
  }
}