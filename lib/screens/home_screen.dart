import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top greeting row
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: const Color(0xFF7C5CFC),
                  child: const Text('H',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Welcome back,',
                        style: TextStyle(color: Colors.grey, fontSize: 13)),
                    Text('Hariharan',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
                const Spacer(),
                CircleAvatar(
                  radius: 18,
                  backgroundColor: const Color(0xFF1A1B26),
                  child: const Icon(Icons.notifications_none_rounded,
                      color: Colors.white, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Hero budget card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFD4AF37),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Monthly Budget',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black)),
                      SizedBox(height: 4),
                      Text('₹13,000 of ₹20,000 used',
                          style: TextStyle(fontSize: 12, color: Colors.black87)),
                    ],
                  ),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        height: 60,
                        width: 60,
                        child: CircularProgressIndicator(
                          value: 0.65,
                          strokeWidth: 6,
                          backgroundColor: Colors.black26,
                          valueColor: const AlwaysStoppedAnimation(Colors.black),
                        ),
                      ),
                      const Text('65%',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: Colors.black)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text('Overview',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
            const SizedBox(height: 12),

            // Stat cards grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: 1.1,
              children: [
                _StatCard(
                  icon: Icons.shopping_bag_rounded,
                  iconColor: const Color(0xFF7C5CFC),
                  iconBg: const Color(0xFF2A2247),
                  value: '₹3,240',
                  label: 'This Week',
                  subtitle: 'spent',
                ),
                _StatCard(
                  icon: Icons.receipt_long_rounded,
                  iconColor: const Color(0xFF4CAF8C),
                  iconBg: const Color(0xFF1F3329),
                  value: '12',
                  label: 'Transactions',
                  subtitle: 'this month',
                ),
                _StatCard(
                  icon: Icons.warning_amber_rounded,
                  iconColor: const Color(0xFFE57373),
                  iconBg: const Color(0xFF3A2424),
                  value: '₹850',
                  label: 'Over Budget',
                  subtitle: 'Dining',
                ),
                _StatCard(
                  icon: Icons.savings_rounded,
                  iconColor: const Color(0xFFD4AF37),
                  iconBg: const Color(0xFF3A331C),
                  value: '₹5,000',
                  label: 'Savings',
                  subtitle: 'on track',
                ),
              ],
            ),
            const SizedBox(height: 24),

            const Text('Recent Transactions',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
            const SizedBox(height: 12),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String value;
  final String label;
  final String subtitle;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.value,
    required this.label,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1B26),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: iconBg,
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const Spacer(),
          Text(value,
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(fontSize: 13, color: Colors.white)),
          Text(subtitle,
              style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }
}