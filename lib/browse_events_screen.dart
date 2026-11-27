import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// ignore: unused_import
import 'package:flutter_application_1/models.dart';
import 'package:flutter_application_1/app_theme.dart';
import 'package:flutter_application_1/app_background.dart';
import 'package:flutter_application_1/home_nav_button.dart';
import 'package:flutter_application_1/kindspark_logo.dart';
import 'event_registration_screen.dart';

class BrowseEventsScreen extends StatelessWidget {
  const BrowseEventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          children: [
            const KindSparkLogo(),
            const SizedBox(height: 12),
            Text('Upcoming Events',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.deepPink,
                      fontSize: 22,
                    )),
            const SizedBox(height: 16),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('events').snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final events = snapshot.data!.docs;
                  return ListView.separated(
                    itemCount: events.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final event = events[index].data() as Map<String, dynamic>;
                      return InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => EventRegistrationScreen(eventId: events[index].id),
                          ),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AppColors.primaryPink),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(event['title'],
                                        style: const TextStyle(fontWeight: FontWeight.w700)),
                                    const SizedBox(height: 4),
                                    Text('${event['date']}  ·  ${event['time']}',
                                        style: const TextStyle(
                                            fontSize: 12, color: AppColors.textMuted)),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right, color: AppColors.deepPink),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            HomeNavButton(onTap: () => Navigator.of(context).pop()),
            
          ],
        ),
      ),
    );
  }
}