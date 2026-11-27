enum UserRole { organizer, volunteer }

class VolunteerEvent {
  VolunteerEvent({
    required this.title,
    required this.date,
    required this.time,
    required this.location,
    required this.capacity,
    required this.description,
    this.registeredVolunteers = const [],
  });

  final String title;
  final String date;
  final String time;
  final String location;
  final int capacity;
  final String description;
  final List<String> registeredVolunteers;

  int get registeredCount => registeredVolunteers.length;

  VolunteerEvent copyWith({List<String>? registeredVolunteers}) {
    return VolunteerEvent(
      title: title,
      date: date,
      time: time,
      location: location,
      capacity: capacity,
      description: description,
      registeredVolunteers: registeredVolunteers ?? this.registeredVolunteers,
    );
  }
}

class TrainingModule {
  TrainingModule({
    required this.title,
    required this.description,
    required this.content,
    this.completed = false,
  });

  final String title;
  final String description;
  final String content;
  bool completed;
}

class DemoData {
  DemoData._();

  static List<VolunteerEvent> events = [
    VolunteerEvent(
      title: 'Community Park Cleanup',
      date: '24 Jun 2026',
      time: '8:00 AM – 12:00 PM',
      location: '1 Bishan-Ang Mo Kio Park, 569931',
      capacity: 30,
      description:
          'Join us for a community cleanup event as we work together to '
          'keep our park clean and beautiful. Gloves, bags and '
          'refreshments will be provided.',
      registeredVolunteers: List.generate(21, (i) => 'Volunteer ${i + 1}'),
    ),
    VolunteerEvent(
      title: 'Beach Shoreline Restoration',
      date: '02 Jul 2026',
      time: '7:30 AM – 11:00 AM',
      location: 'East Coast Park, Sector B',
      capacity: 25,
      description:
          'Help restore the shoreline by clearing debris and planting '
          'native vegetation. Suitable for all fitness levels.',
      registeredVolunteers: List.generate(8, (i) => 'Volunteer ${i + 1}'),
    ),
  ];

  static List<TrainingModule> modules = [
    TrainingModule(
      title: 'Volunteer Responsibilities',
      description:
          'Understand your assigned tasks and what is expected of you '
          'on event day.',
      content: 'Welcome to your volunteer responsibilities briefing.\n\n'
          '• Arrive at least 15 minutes before your assigned shift.\n'
          '• Check in with the event organizer on arrival.\n'
          '• Complete the tasks assigned to your team for the day.\n'
          '• Take breaks as scheduled and stay hydrated.\n'
          '• Let the organizer know if you need to leave early.',
    ),
    TrainingModule(
      title: 'Safety Briefing',
      description:
          'Event rules, safety procedures, and expected conduct while '
          'volunteering.',
      content: 'Welcome to the safety briefing.\n\n'
          '• Always wear the safety gear provided (gloves, vest, etc.).\n'
          '• Follow all posted event rules and organizer instructions.\n'
          '• Know the location of first aid stations and exits.\n'
          '• Report unsafe conditions or hazards immediately.\n'
          '• In an emergency, follow the event\'s evacuation procedure.',
    ),
    TrainingModule(
      title: 'Pre-Event Orientation',
      description:
          'A short walkthrough to help you feel prepared before you '
          'arrive.',
      content: 'Welcome to the pre-event orientation.\n\n'
          '• Review the event location and parking/transport options.\n'
          '• Bring comfortable clothing suited to the activity.\n'
          '• Bring a water bottle — refreshments will also be provided.\n'
          '• Meet your team lead at the registration desk on arrival.\n'
          '• Questions? Reach out to the organizer beforehand.',
    ),
  ];

  static List<String> quizQuestions = [
    'What should you do first if you notice a safety hazard on site?',
    'Who should you report to if you need to leave the event early?',
    'What protective equipment is provided for the cleanup event?',
  ];
}
