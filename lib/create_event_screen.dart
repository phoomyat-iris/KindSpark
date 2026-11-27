import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// ignore: unused_import
import 'package:flutter_application_1/models.dart';
import 'package:flutter_application_1/app_theme.dart';
import 'package:flutter_application_1/app_background.dart';
import 'package:flutter_application_1/kindspark_logo.dart';

class CreateEventScreen extends StatefulWidget {
  final String? eventId; // optional eventId for deletion
  const CreateEventScreen({super.key, this.eventId});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();
  final _locationController = TextEditingController();
  final _capacityController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _imageController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    _locationController.dispose();
    _capacityController.dispose();
    _descriptionController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      _dateController.text = '${picked.day}/${picked.month}/${picked.year}';
    }
  }

  Future<void> _publish() async {
    if (!_formKey.currentState!.validate()) return;

    await FirebaseFirestore.instance.collection('events').add({
      'title': _titleController.text.trim(),
      'date': _dateController.text.trim(),
      'time': _timeController.text.trim(),
      'location': _locationController.text.trim(),
      'capacity': int.parse(_capacityController.text.trim()),
      'description': _descriptionController.text.trim(),
      'organizerId': FirebaseAuth.instance.currentUser!.uid,
      'registeredVolunteers': [],
      'image': _imageController.text.trim(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Event published!')),
    );
    Navigator.of(context).pop();
  }

  Future<void> _deleteEvent() async {
    if (widget.eventId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No eventId provided to delete.')),
      );
      return;
    }

    await FirebaseFirestore.instance
        .collection('events')
        .doc(widget.eventId)
        .delete();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Event deleted!')),
    );
    Navigator.of(context).pop();
  }

  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white60,
          title: const Text(
            'Confirm',
            style: TextStyle(color: Colors.blue, fontSize: 20),
          ),
          content: const Text(
            'Proceed to delete this event?',
            style: TextStyle(color: Colors.black, fontSize: 16),
          ),
          actions: [
            MaterialButton(
              child: const Text('OK'),
              onPressed: () async {
                Navigator.of(context).pop();
                await _deleteEvent();
              },
            ),
            MaterialButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const KindSparkLogo(),
              const SizedBox(height: 12),
              Text('Create Event',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.deepPink,
                        fontSize: 22,
                      )),
              const SizedBox(height: 20),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(hintText: 'Event title'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _dateController,
                      readOnly: true,
                      onTap: _pickDate,
                      decoration: const InputDecoration(
                        hintText: 'Date',
                        suffixIcon: Icon(Icons.calendar_today, size: 18),
                      ),
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Required' : null,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      controller: _timeController,
                      decoration:
                          const InputDecoration(hintText: 'e.g. 8AM–12PM'),
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Required' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(hintText: 'Event location'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _capacityController,
                keyboardType: TextInputType.number,
                decoration:
                    const InputDecoration(hintText: 'Volunteer capacity'),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Required';
                  if (int.tryParse(v.trim()) == null) return 'Numbers only';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descriptionController,
                maxLines: 4,
                decoration: const InputDecoration(hintText: 'Description'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _imageController,
                decoration: const InputDecoration(
                  hintText: 'Image filename (e.g. map_placeholder.png)',
                ),
              ),
              const SizedBox(height: 16),
              if (_imageController.text.isNotEmpty)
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
                      'assets/${_imageController.text}',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _publish,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryPink),
                  child: const Text('Publish Event'),
                ),
              ),
              const SizedBox(height: 12),
              // 🔧 Delete button always visible
              FilledButton(
                child: const Text("Delete"),
                onPressed: _confirmDelete,
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}