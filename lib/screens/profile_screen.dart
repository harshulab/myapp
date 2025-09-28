import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=12'), // Placeholder image
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Anjali Sharma', // Placeholder name
                      style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '+91 98765 43210', // Placeholder phone number
                      style: textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Card(
              child: ListTile(
                leading: const Icon(Icons.credit_card),
                title: const Text('Aadhaar Card'),
                subtitle: const Text('XXXX XXXX XXXX 1234'), // Placeholder Aadhaar number
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // TODO: Implement Aadhaar card details view
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
