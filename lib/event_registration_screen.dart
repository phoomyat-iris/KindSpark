import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
// ignore: unused_import
import 'package:flutter_application_1/models.dart';
import 'package:flutter_application_1/app_theme.dart';
import 'package:flutter_application_1/app_background.dart';
import 'package:flutter_application_1/home_nav_button.dart';

class EventRegistrationScreen extends StatefulWidget {
  const EventRegistrationScreen({super.key, required this.eventId});
  final String eventId;

  @override
  State<EventRegistrationScreen> createState() => _EventRegistrationScreenState();
}

class _EventRegistrationScreenState extends State<EventRegistrationScreen> {
  bool _registered = false;

  Future<void> _register(Map<String, dynamic> event) async {
    final eventRef = FirebaseFirestore.instance.collection('events').doc(widget.eventId);
    final registered = List<String>.from(event['registeredVolunteers']);
    if (registered.length >= event['capacity']) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('This event is full.')),
      );
      return;
    }
    registered.add(FirebaseAuth.instance.currentUser!.uid);
    await eventRef.update({'registeredVolunteers': registered});
    setState(() => _registered = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("You're registered! See you there.")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance.collection('events').doc(widget.eventId).snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final event = snapshot.data!.data() as Map<String, dynamic>;

        return AppBackground(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              children: [
                Text('Register',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.deepPink,
                          fontSize: 24,
                        )),
                const SizedBox(height: 4),
                Text(event['title'],
                    style: const TextStyle(
                      color: AppColors.deepPink,
                      fontWeight: FontWeight.w600,
                    )),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _Chip(icon: Icons.event, label: event['date'])),
                    const SizedBox(width: 8),
                    Expanded(child: _Chip(icon: Icons.access_time, label: event['time'])),
                  ],
                ),
                const SizedBox(height: 8),
                _Chip(icon: Icons.location_on, label: event['location']),
                const SizedBox(height: 8),
                _Chip(
                  icon: Icons.groups,
                  label:
                      'Volunteers  -  ${event['registeredVolunteers'].length}/${event['capacity']}',
                ),
                const SizedBox(height: 20),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('About the Event',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.deepPink,
                            fontSize: 16,
                          )),
                ),
                const SizedBox(height: 6),
                Text(event['description'],
                    textAlign: TextAlign.left,
                    style: const TextStyle(fontSize: 13, color: AppColors.textDark)),
                const SizedBox(height: 16),
                // 🔧 Show event image if available
                if (event['image'] != null && event['image'].toString().isNotEmpty)
                  Container(
                    height: 150,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.softPink,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.primaryPink),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        'assets/img/${event['image']}', // load asset by filename
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _registered ? null : () => _register(event),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryPink,
                      disabledBackgroundColor: AppColors.softPink,
                    ),
                    child: Text(_registered ? 'REGISTERED ✓' : 'REGISTER NOW'),
                  ),
                ),
                const SizedBox(height: 12),
                HomeNavButton(
                  onTap: () => Navigator.of(context).popUntil((route) => route.isFirst),
                ),
                
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.primaryPink),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.deepPink),
          const SizedBox(width: 6),
          Expanded(
            child: Text(label, style: const TextStyle(fontSize: 12), overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }
}