import 'package:flutter/material.dart';
import '../widgets/dashboard_shell.dart';
import '../widgets/dashboard_widgets.dart';

class PlayerDashboard extends StatelessWidget {
  final String username;
  const PlayerDashboard({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return DashboardShell(
      roleLabel: 'Player',
      username: username,
      items: [
        DashboardMenuItem(Icons.dashboard, 'Dashboard',
            (_) => _PlayerOverview(username: username)),
        DashboardMenuItem(Icons.emoji_events, 'Events',
            (_) => const PlaceholderPage(title: 'Events')),
        DashboardMenuItem(Icons.scoreboard, 'Results',
            (_) => const PlaceholderPage(title: 'Results')),
        DashboardMenuItem(Icons.workspace_premium, 'Certificates',
            (_) => const PlaceholderPage(title: 'Certificates')),
        DashboardMenuItem(Icons.person, 'My Profile',
            (_) => const PlaceholderPage(title: 'My Profile')),
      ],
    );
  }
}

class _PlayerOverview extends StatelessWidget {
  final String username;
  const _PlayerOverview({required this.username});

  @override
  Widget build(BuildContext context) {
    return PagePad(
      children: [
        PageHeader(
          title: 'Welcome, $username',
          subtitle: 'Your sports activity',
        ),
        // Profile summary
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: cardDecoration(),
          child: const Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: kPrimary,
                child: Icon(Icons.person, color: Colors.white, size: 28),
              ),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Arun M',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Malabar Arts & Science College • BA English • Sem 3',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8),
              StatusBadge('Active'),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const StatGrid(
          cards: [
            StatCard(
              icon: Icons.emoji_events,
              label: 'Events Joined',
              value: '2',
              color: Color(0xFF3B82F6),
            ),
            StatCard(
              icon: Icons.scoreboard,
              label: 'Results Published',
              value: '1',
              color: Colors.green,
            ),
            StatCard(
              icon: Icons.workspace_premium,
              label: 'Certificates',
              value: '1',
              color: Colors.orange,
            ),
          ],
        ),
        const SizedBox(height: 16),
        TwoColumn(
          left: const DashboardPanel(
            title: 'Upcoming Events',
            child: Column(
              children: [
                InfoRow(
                  icon: Icons.emoji_events,
                  title: 'Inter-College Football',
                  subtitle: 'Coordinator: Dr. Suresh • Jan 15, 2027',
                  trailing: StatusBadge('Open'),
                ),
                InfoRow(
                  icon: Icons.emoji_events,
                  title: 'Athletics Meet',
                  subtitle: 'Coordinator: Prof. Anitha • Feb 02, 2027',
                  trailing: StatusBadge('Upcoming'),
                ),
              ],
            ),
          ),
          right: DashboardPanel(
            title: 'Results & Certificates',
            child: Column(
              children: [
                const InfoRow(
                  icon: Icons.scoreboard,
                  title: 'Basketball Championship',
                  subtitle: 'Malabar Arts won 62 – 58',
                  trailing: StatusBadge('Published'),
                ),
                InfoRow(
                  icon: Icons.workspace_premium,
                  title: 'Participation Certificate',
                  subtitle: 'Basketball Championship',
                  trailing: IconButton(
                    tooltip: 'Download',
                    icon: const Icon(Icons.download, color: kPrimary),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                              'Download will work once the server is connected'),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}