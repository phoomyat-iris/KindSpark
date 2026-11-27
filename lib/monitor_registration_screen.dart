import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// ignore: unused_import
import 'package:flutter_application_1/models.dart';
import 'package:flutter_application_1/app_theme.dart';
import 'package:flutter_application_1/app_background.dart';
import 'package:flutter_application_1/kindspark_logo.dart';

class MonitorRegistrationScreen extends StatelessWidget {
  const MonitorRegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          children: [
            const KindSparkLogo(),
            const SizedBox(height: 12),
            Text('Monitor Registration',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.deepPink,
                      fontSize: 22,
                    )),
            const SizedBox(height: 16),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('events').snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                  final events = snapshot.data!.docs;
                  return ListView.separated(
                    itemCount: events.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final event = events[index].data() as Map<String, dynamic>;
                      return Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.primaryPink),
                        ),
                        child: ExpansionTile(
                          tilePadding: EdgeInsets.zero,
                          title: Text(event['title'],
                              style: const TextStyle(fontWeight: FontWeight.w700)),
                          subtitle: Text(
                            '${event['registeredVolunteers'].length}/${event['capacity']} registered',
                            style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                          ),
                          children: (event['registeredVolunteers'] as List<dynamic>)
                              .map((name) => ListTile(
                                    dense: true,
                                    leading: const Icon(Icons.person,
                                        color: AppColors.deepPink, size: 18),
                                    title: Text(name, style: const TextStyle(fontSize: 13)),
                                  ))
                              .toList(),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}