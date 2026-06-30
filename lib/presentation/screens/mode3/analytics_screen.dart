import 'package:flutter/material.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Analytics'),
        actions: [
          Container(
            margin: const EdgeInsets.only(
              right: 12,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: Colors.purple.withOpacity(.15),
              borderRadius:
                  BorderRadius.circular(20),
            ),
            child: const Text(
              '🟣 Mode 3',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// Summary Cards
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    title: 'Total Scans',
                    value: '12,458',
                    icon: Icons.qr_code_scanner,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    title: 'Today',
                    value: '326',
                    icon: Icons.today,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    title: 'Last 7 Days',
                    value: '2,114',
                    icon: Icons.date_range,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    title: 'Last 30 Days',
                    value: '8,734',
                    icon: Icons.calendar_month,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// Scan Chart
            _SectionCard(
              title: 'Daily Scan Trend',
              child: SizedBox(
                height: 220,
                child: Center(
                  child: Icon(
                    Icons.bar_chart,
                    size: 80,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Country Analytics
            _SectionCard(
              title: 'Country Wise Scans',
              child: Column(
                children: const [
                  _CountryItem(
                    country: 'Bangladesh',
                    scans: '4,250',
                  ),
                  _CountryItem(
                    country: 'India',
                    scans: '2,800',
                  ),
                  _CountryItem(
                    country: 'USA',
                    scans: '1,950',
                  ),
                  _CountryItem(
                    country: 'UK',
                    scans: '1,220',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// Device Analytics
            _SectionCard(
              title: 'Device Analytics',
              child: Column(
                children: const [
                  _DeviceItem(
                    name: 'Android',
                    value: '65%',
                  ),
                  _DeviceItem(
                    name: 'iPhone',
                    value: '25%',
                  ),
                  _DeviceItem(
                    name: 'Windows',
                    value: '10%',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// Last Scan
            _SectionCard(
              title: 'Last Scan Information',
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: const [
                  ListTile(
                    leading:
                        Icon(Icons.access_time),
                    title:
                        Text('Last Scan Time'),
                    subtitle:
                        Text('25 Jun 2026 10:35 PM'),
                  ),
                  Divider(),
                  ListTile(
                    leading:
                        Icon(Icons.public),
                    title: Text('Country'),
                    subtitle:
                        Text('Bangladesh'),
                  ),
                  Divider(),
                  ListTile(
                    leading:
                        Icon(Icons.phone_android),
                    title: Text('Device'),
                    subtitle:
                        Text('Android'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// Top QR
            _SectionCard(
              title: 'Top Performing QR',
              child: Column(
                children: const [
                  ListTile(
                    leading:
                        Icon(Icons.qr_code),
                    title: Text(
                      'Restaurant Menu QR',
                    ),
                    trailing:
                        Text('3,250'),
                  ),
                  ListTile(
                    leading:
                        Icon(Icons.qr_code),
                    title: Text(
                      'Business Profile QR',
                    ),
                    trailing:
                        Text('2,410'),
                  ),
                  ListTile(
                    leading:
                        Icon(Icons.qr_code),
                    title: Text(
                      'Product Catalog QR',
                    ),
                    trailing:
                        Text('1,870'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.download,
                ),
                label: const Text(
                  'Export Report',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 30),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(title),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _SectionCard({
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _CountryItem extends StatelessWidget {
  final String country;
  final String scans;

  const _CountryItem({
    required this.country,
    required this.scans,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.public),
      title: Text(country),
      trailing: Text(scans),
    );
  }
}

class _DeviceItem extends StatelessWidget {
  final String name;
  final String value;

  const _DeviceItem({
    required this.name,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading:
          const Icon(Icons.devices),
      title: Text(name),
      trailing: Text(value),
    );
  }
}