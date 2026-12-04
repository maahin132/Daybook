
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  void _showComingSoon(String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name screen coming soon!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : AppTheme.midnightBlue;
    final mutedColor = isDark ? AppTheme.silver : Colors.blueGrey;
    final cardColor = Theme.of(context).cardTheme.color ??
        (isDark ? AppTheme.darkSurface : Colors.white);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Column(
        children: [
          // Top Header - Rounded Bottom Corners
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
            child: Container(
              width: double.infinity,
              color: AppTheme.midnightBlue,
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 13, 20, 16),
                  child: Row(
                    children: [
                      Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.menu_book_rounded,
                          color: AppTheme.midnightBlue,
                          size: 23,
                        ),
                      ),
                      const SizedBox(width: 11),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'DAYBOOK',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Business Management',
                              style: TextStyle(
                                color: AppTheme.silver,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () =>
                            _showComingSoon('Notifications'),
                        icon: const Icon(
                          Icons.notifications_none_rounded,
                          color: Colors.white,
                          size: 23,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Scrollable Dashboard Content
          Expanded(
            child: SafeArea(
              top: false,
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Greeting
                    Text(
                      'WELCOME BACK',
                      style: TextStyle(
                        color: mutedColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.7,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Your Business',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Here is your business overview.',
                      style: TextStyle(
                        color: mutedColor,
                        fontSize: 12,
                      ),
                    ),

                    const SizedBox(height: 19),

                    // Combined Balance Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: AppTheme.midnightBlue,
                        borderRadius: BorderRadius.circular(17),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.account_balance_wallet_outlined,
                                color: AppTheme.silver,
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Total Balance',
                                style: TextStyle(
                                  color: AppTheme.silver,
                                  fontSize: 12,
                                ),
                              ),
                              const Spacer(),
                              const Icon(
                                Icons.visibility_outlined,
                                color: Colors.white70,
                                size: 18,
                              ),
                            ],
                          ),
                          const SizedBox(height: 9),
                          const Text(
                            '₹ 0.00',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 17),
                          Container(
                            height: 1,
                            color: Colors.white24,
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              const Expanded(
                                child: _BalanceInfo(
                                  title: 'Received',
                                  amount: '₹ 0.00',
                                  icon: Icons.arrow_downward_rounded,
                                  color: Color(0xFF78D6A9),
                                ),
                              ),
                              Container(
                                height: 35,
                                width: 1,
                                color: Colors.white24,
                              ),
                              const SizedBox(width: 15),
                              const Expanded(
                                child: _BalanceInfo(
                                  title: 'Paid',
                                  amount: '₹ 0.00',
                                  icon: Icons.arrow_upward_rounded,
                                  color: Color(0xFFFF9B9B),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 23),

                    // Quick Actions
                    Row(
                      children: [
                        Expanded(
                          child: _SectionHeading(
                            title: 'Quick Actions',
                            color: textColor,
                          ),
                        ),
                        Text(
                          'View All  ›',
                          style: TextStyle(
                            color: mutedColor,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: _QuickAction(
                            icon: Icons.add_rounded,
                            title: 'Payment',
                            color: AppTheme.midnightBlue,
                            background: cardColor,
                            onTap: () => _showComingSoon('Payment'),
                          ),
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: _QuickAction(
                            icon: Icons.receipt_long_outlined,
                            title: 'New Bill',
                            color: textColor,
                            background: cardColor,
                            onTap: () => _showComingSoon('New Bill'),
                          ),
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: _QuickAction(
                            icon: Icons.people_outline_rounded,
                            title: 'Parties',
                            color: textColor,
                            background: cardColor,
                            onTap: () => _showComingSoon('Parties'),
                          ),
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: _QuickAction(
                            icon: Icons.groups_2_outlined,
                            title: 'Workers',
                            color: textColor,
                            background: cardColor,
                            onTap: () => _showComingSoon('Workers'),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Business Overview
                    _SectionHeading(
                      title: 'Business Overview',
                      color: textColor,
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: _OverviewCard(
                            icon: Icons.work_outline_rounded,
                            title: 'Active Jobs',
                            amount: '0',
                            background: cardColor,
                            textColor: textColor,
                            mutedColor: mutedColor,
                          ),
                        ),
                        const SizedBox(width: 11),
                        Expanded(
                          child: _OverviewCard(
                            icon: Icons.pending_actions_rounded,
                            title: 'Pending Amount',
                            amount: '₹ 0.00',
                            background: cardColor,
                            textColor: textColor,
                            mutedColor: mutedColor,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Recent Activity
                    Row(
                      children: [
                        Expanded(
                          child: _SectionHeading(
                            title: 'Recent Activity',
                            color: textColor,
                          ),
                        ),
                        TextButton(
                          onPressed: () =>
                              _showComingSoon('Transactions'),
                          child: Text(
                            'View All',
                            style: TextStyle(
                              color: mutedColor,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        vertical: 23,
                        horizontal: 15,
                      ),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.receipt_long_outlined,
                            color: mutedColor,
                            size: 31,
                          ),
                          const SizedBox(height: 9),
                          Text(
                            'No transactions yet',
                            style: TextStyle(
                              color: textColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Your recent activity will appear here.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: mutedColor,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      // Fixed Bottom Navigation
      bottomNavigationBar: _BottomNavigation(
        isDark: isDark,
        cardColor: cardColor,
        onTap: _showComingSoon,
      ),
    );
  }
}

// Balance Information
class _BalanceInfo extends StatelessWidget {
  final String title;
  final String amount;
  final IconData icon;
  final Color color;

  const _BalanceInfo({
    required this.title,
    required this.amount,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 15),
            const SizedBox(width: 5),
            Text(
              title,
              style: const TextStyle(
                color: AppTheme.silver,
                fontSize: 11,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Text(
          amount,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

// Section Heading
class _SectionHeading extends StatelessWidget {
  final String title;
  final Color color;

  const _SectionHeading({
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        color: color,
        fontSize: 16,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

// Quick Action
class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final Color background;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.title,
    required this.color,
    required this.background,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          height: 82,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 23),
              const SizedBox(height: 7),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: color,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Overview Card
class _OverviewCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String amount;
  final Color background;
  final Color textColor;
  final Color mutedColor;

  const _OverviewCard({
    required this.icon,
    required this.title,
    required this.amount,
    required this.background,
    required this.textColor,
    required this.mutedColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: mutedColor, size: 21),
          const SizedBox(height: 11),
          Text(
            title,
            style: TextStyle(
              color: mutedColor,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            amount,
            style: TextStyle(
              color: textColor,
              fontSize: 19,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

// Bottom Navigation
class _BottomNavigation extends StatelessWidget {
  final bool isDark;
  final Color cardColor;
  final ValueChanged<String> onTap;

  const _BottomNavigation({
    required this.isDark,
    required this.cardColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor =
        isDark ? AppTheme.silver : AppTheme.midnightBlue;
    final inactiveColor =
        isDark ? Colors.white60 : Colors.blueGrey;

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(28),
        topRight: Radius.circular(28),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          border: Border(
            top: BorderSide(
              color: isDark
                  ? Colors.white10
                  : AppTheme.silver.withValues(alpha: 0.25),
            ),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 8,
            ),
            child: Row(
              children: [
                _NavItem(
                  icon: Icons.home_rounded,
                  label: 'Home',
                  selected: true,
                  activeColor: activeColor,
                  inactiveColor: inactiveColor,
                  onTap: () {},
                ),
                _NavItem(
                  icon: Icons.receipt_long_outlined,
                  label: 'Transactions',
                  selected: false,
                  activeColor: activeColor,
                  inactiveColor: inactiveColor,
                  onTap: () => onTap('Transactions'),
                ),
                _NavItem(
                  icon: Icons.people_outline_rounded,
                  label: 'Parties',
                  selected: false,
                  activeColor: activeColor,
                  inactiveColor: inactiveColor,
                  onTap: () => onTap('Parties'),
                ),
                _NavItem(
                  icon: Icons.groups_2_outlined,
                  label: 'Workers',
                  selected: false,
                  activeColor: activeColor,
                  inactiveColor: inactiveColor,
                  onTap: () => onTap('Workers'),
                ),
                _NavItem(
                  icon: Icons.grid_view_rounded,
                  label: 'More',
                  selected: false,
                  activeColor: activeColor,
                  inactiveColor: inactiveColor,
                  onTap: () => onTap('More'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Navigation Item
class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final Color activeColor;
  final Color inactiveColor;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? activeColor : inactiveColor;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 21),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: color,
                  fontSize: 9,
                  fontWeight:
                      selected ? FontWeight.w800 : FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              if (selected)
                Container(
                  height: 3,
                  width: 16,
                  decoration: BoxDecoration(
                    color: activeColor,
                    borderRadius: BorderRadius.circular(5),
                  ),
                )
              else
                const SizedBox(height: 3),
            ],
          ),
        ),
      ),
    );
  }
}
