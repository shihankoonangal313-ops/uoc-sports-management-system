import 'package:flutter/material.dart';
import 'login_screen.dart';

/// Public landing page shown when the app opens.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _primary = Color(0xFF1E3A8A);
  static const _accent = Color(0xFF3B82F6);

  // ---- Sample content (replace with real data from the API later) ----
  static const _stats = [
    ('Colleges', '45+', Icons.school),
    ('Students', '1,200+', Icons.person),
    ('Events', '12+', Icons.emoji_events),
  ];

  // icon, title, short text, gradient colours
  static const _covers = [
    (
      Icons.event,
      'Events & Fixtures',
      'Browse events, dates, venues and match schedules.',
      [Color(0xFF1E3A8A), Color(0xFF3B82F6)]
    ),
    (
      Icons.scoreboard,
      'Results',
      'Follow published scores, winners and standings.',
      [Color(0xFF047857), Color(0xFF34D399)]
    ),
    (
      Icons.workspace_premium,
      'Certificates',
      'Download participation and winner certificates.',
      [Color(0xFFB45309), Color(0xFFFBBF24)]
    ),
    (
      Icons.support_agent,
      'Complaints & Requests',
      'Send complaints and requests to the University and track them.',
      [Color(0xFF6D28D9), Color(0xFFA78BFA)]
    ),
  ];

  static const _events = [
    ('Inter-College Football', 'Jan 15, 2027', 'Calicut University Ground', 'Open'),
    ('Athletics Meet', 'Feb 02, 2027', 'Main Stadium', 'Upcoming'),
    ('Basketball Championship', 'Dec 10, 2026', 'Indoor Arena', 'Closed'),
  ];

  void _openLogin(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  Widget _centered(Widget child) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1000),
        child: child,
      ),
    );
  }

  Widget _section(String title, String subtitle, Widget body) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 36, 20, 0),
      child: _centered(
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 14, color: Color(0xFF64748B)),
            ),
            const SizedBox(height: 16),
            body,
          ],
        ),
      ),
    );
  }

  BoxDecoration get _cardDecoration => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(15),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      );

  Widget _buildHero(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 56),
      child: _centered(
        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Icon(Icons.sports_soccer, color: Colors.white, size: 28),
                    SizedBox(width: 8),
                    Text(
                      'UOC Sports',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                TextButton(
                  onPressed: () => _openLogin(context),
                  child: const Text(
                    'Login',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 48),
            const Text(
              'University Sports\nManagement System',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                height: 1.2,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => _openLogin(context),
              icon: const Icon(Icons.login),
              label: const Text(
                'LOGIN TO CONTINUE',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: _primary,
                elevation: 0,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStats() {
    return Transform.translate(
      offset: const Offset(0, -28),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: _centered(
          Row(
            children: [
              for (var i = 0; i < _stats.length; i++) ...[
                if (i > 0) const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: _cardDecoration,
                    child: Column(
                      children: [
                        Icon(_stats[i].$3, color: _accent),
                        const SizedBox(height: 6),
                        Text(
                          _stats[i].$2,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: _primary,
                          ),
                        ),
                        Text(
                          _stats[i].$1,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _circle(double size, int alpha) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withAlpha(alpha),
      ),
    );
  }

  Widget _buildCoverCard(
    BuildContext context,
    (IconData, String, String, List<Color>) c,
    bool wide,
  ) {
    return AspectRatio(
      aspectRatio: wide ? 1.9 : 1.1,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          children: [
            // Background: gradient + soft shapes + big faded icon
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: c.$4,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
            Positioned(right: -30, top: -30, child: _circle(130, 28)),
            Positioned(right: 50, bottom: -60, child: _circle(120, 20)),
            Positioned(
              right: 14,
              bottom: 10,
              child: Icon(
                c.$1,
                size: wide ? 96 : 60,
                color: Colors.white.withAlpha(70),
              ),
            ),
            // Dark fade so the text stays readable
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.transparent, Colors.black.withAlpha(90)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
            // Text
            Padding(
              padding: EdgeInsets.all(wide ? 20 : 14),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    c.$2,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: wide ? 20 : 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Padding(
                    padding: EdgeInsets.only(right: wide ? 90 : 0),
                    child: Text(
                      c.$3,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withAlpha(235),
                        fontSize: wide ? 13 : 11,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Tap anywhere on the card -> login
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(onTap: () => _openLogin(context)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCovers(BuildContext context, double width) {
    final wide = width >= 700;
    Widget row(int a, int b) => Row(
          children: [
            Expanded(child: _buildCoverCard(context, _covers[a], wide)),
            const SizedBox(width: 12),
            Expanded(child: _buildCoverCard(context, _covers[b], wide)),
          ],
        );
    return Column(
      children: [
        row(0, 1),
        const SizedBox(height: 12),
        row(2, 3),
      ],
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Open':
        return Colors.green;
      case 'Upcoming':
        return _accent;
      default:
        return Colors.grey;
    }
  }

  Widget _buildEvents(BuildContext context) {
    return Column(
      children: _events.map((e) {
        final color = _statusColor(e.$4);
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          decoration: _cardDecoration,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => _openLogin(context),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    const Icon(Icons.emoji_events, color: _primary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            e.$1,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${e.$2} • ${e.$3}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: color.withAlpha(30),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        e.$4,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: color,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHero(context),
            _buildStats(),
            _section(
              'What it covers',
              'Tap any card to log in.',
              _buildCovers(context, width),
            ),
            _section(
              'Upcoming events',
              'Sample events. Tap an event to log in and see details.',
              _buildEvents(context),
            ),
            const SizedBox(height: 32),
            Container(
              width: double.infinity,
              color: _primary,
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: const Text(
                '© 2025 University of Calicut • Sports Management',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Colors.white70),
              ),
            ),
          ],
        ),
      ),
    );
  }
}