import 'package:flutter/material.dart';
import '../widgets/stat_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: width < 600
            ? _mobileLayout()
            : _desktopLayout(),
      ),
    );
  }

  Widget _mobileLayout() {
    return ListView(
      children: const [
        StatCard(
          title: 'Utilisateurs',
          value: '1 245',
          icon: Icons.people,
          color: Colors.blue,
        ),
        SizedBox(height: 16),
        StatCard(
          title: 'Revenus',
          value: '12 300 FCFA',
          icon: Icons.attach_money,
          color: Colors.green,
        ),
        SizedBox(height: 16),
        StatCard(
          title: 'Commandes',
          value: '320',
          icon: Icons.shopping_cart,
          color: Colors.orange,
        ),
      ],
    );
  }

  Widget _desktopLayout() {
    return GridView.count(
      crossAxisCount: 3,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: const [
        StatCard(
          title: 'Utilisateurs',
          value: '1 245',
          icon: Icons.people,
          color: Colors.blue,
        ),
        StatCard(
          title: 'Revenus',
          value: '12 300 FCFA',
          icon: Icons.attach_money,
          color: Colors.green,
        ),
        StatCard(
          title: 'Commandes',
          value: '320',
          icon: Icons.shopping_cart,
          color: Colors.orange,
        ),
      ],
    );
  }
}
