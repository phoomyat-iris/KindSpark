import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_theme.dart';
import 'package:flutter_application_1/app_background.dart';
import 'package:flutter_application_1/event_details_screen.dart';
import 'package:flutter_application_1/kindspark_logo.dart';
import 'package:flutter_application_1/profile_screen.dart';
import 'create_event_screen.dart';
// ignore: unused_import
import 'monitor_registration_screen.dart';

class OrganizerHomeScreen extends StatelessWidget {
  const OrganizerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      actions: [
        IconButton(
          icon: const Icon(Icons.account_circle, color: AppColors.textDark),
          tooltip: 'Profile',
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const ProfileScreen()),
          ),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const KindSparkLogo(),
            const SizedBox(height: 8),
            Text(
              'Organizer',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.deepPink,
                    fontSize: 22,
                  ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CreateEventScreen()),
              ),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.white),
              child: const Text('Create Event'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('events').snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return const CircularProgressIndicator();
                  final docs = snapshot.data!.docs;
                  if (docs.isEmpty) {
                    return const Center(child: Text("No events yet"));
                  }
                  return ListView.builder(
                    itemCount: docs.length,
                    itemBuilder: (context, index) {
                      final event = docs[index].data() as Map<String, dynamic>;
                      return Card(
                        child: ListTile(
                          title: Text(event['title']),
                          subtitle: Text(event['date']),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => EventDetailsScreen(eventId: docs[index].id),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const MonitorRegistrationScreen(),
                  ),
                ),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryPink),
                child: const Text('Monitor Registration'),
              ),
            ),
            const SizedBox(height: 32),
            const Icon(
              Icons.volunteer_activism_rounded,
              color: AppColors.primaryPink,
              size: 96,
            ),
          ],
        ),
      ),
    );
  }
}