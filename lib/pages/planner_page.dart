import 'package:flutter/material.dart';

class PlannerPage extends StatefulWidget {
  const PlannerPage({super.key});

  @override
  State<PlannerPage> createState() => _PlannerPageState();
}

class _PlannerPageState extends State<PlannerPage> {
  DateTime selectedDate = DateTime.now();

  final List<StudySession> studySessions = [
    StudySession(
      id: '1',
      buddyName: 'Naam',
      subject: 'Vak',
      date: DateTime.now(),
      time: '14:00 - 16:00',
      color: Colors.blue,
      avatarColor: Colors.green,
    ),
    StudySession(
      id: '2',
      buddyName: 'Naam',
      subject: 'Vak',
      date: DateTime.now(),
      time: '16:30 - 18:30',
      color: Colors.green,
      avatarColor: Colors.blue,
    ),
    StudySession(
      id: '3',
      buddyName: 'Naam',
      subject: 'Vak',
      date: DateTime.now(),
      time: '19:00 - 21:00',
      color: Colors.blue,
      avatarColor: Colors.green,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Planner',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          _buildCalendarHeader(),

          const SizedBox(height: 20),

          Expanded(child: _buildSessionsList()),
        ],
      ),
    );
  }

  Widget _buildCalendarHeader() {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(7, (index) {
              final date = weekStart.add(Duration(days: index));
              final dayNames = ['ma', 'di', 'wo', 'do', 'vr', 'za', 'zo'];
              final isSelected =
                  date.day == selectedDate.day &&
                  date.month == selectedDate.month &&
                  date.year == selectedDate.year;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedDate = date;
                  });
                },
                child: Column(
                  children: [
                    Text(
                      dayNames[index],
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.green : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          date.day.toString(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),

          const SizedBox(height: 20),

          Container(height: 1, color: Colors.grey[300]),
        ],
      ),
    );
  }

  Widget _buildSessionsList() {
    final sessionsForDate = studySessions;

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: sessionsForDate.length,
      itemBuilder: (context, index) {
        final session = sessionsForDate[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _buildSessionCard(session),
        );
      },
    );
  }

  Widget _buildSessionCard(StudySession session) {
    return GestureDetector(
      onTap: () => _showSessionOptionsDialog(session),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: session.color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: session.avatarColor,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Icon(Icons.person, color: Colors.white, size: 30),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    session.buddyName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    session.subject,
                    style: const TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSessionOptionsDialog(StudySession session) {
    final TextEditingController buddyNameController = TextEditingController(
      text: session.buddyName,
    );
    final TextEditingController subjectController = TextEditingController(
      text: session.subject,
    );
    final TextEditingController timeController = TextEditingController(
      text: session.time,
    );

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Sessie beheren'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: buddyNameController,
                  decoration: const InputDecoration(
                    labelText: 'Buddy naam',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: subjectController,
                  decoration: const InputDecoration(
                    labelText: 'Vak',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: timeController,
                  decoration: const InputDecoration(
                    labelText: 'Tijd',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Annuleren'),
            ),
            TextButton(
              onPressed: () {
                _showDeleteConfirmation(context, session);
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Verwijderen'),
            ),
            ElevatedButton(
              onPressed: () {
                _updateSession(
                  session,
                  buddyNameController.text,
                  subjectController.text,
                  timeController.text,
                );
                Navigator.of(context).pop();
              },
              child: const Text('Opslaan'),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteConfirmation(
    BuildContext dialogContext,
    StudySession session,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Sessie verwijderen'),
          content: Text(
            'Weet je zeker dat je de sessie met ${session.buddyName} wilt verwijderen?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Nee'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  studySessions.removeWhere((s) => s.id == session.id);
                });
                Navigator.of(context).pop();
                Navigator.of(dialogContext).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sessie verwijderd')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Ja, verwijderen'),
            ),
          ],
        );
      },
    );
  }

  void _updateSession(
    StudySession session,
    String newBuddyName,
    String newSubject,
    String newTime,
  ) {
    setState(() {
      final index = studySessions.indexWhere((s) => s.id == session.id);
      if (index != -1) {
        studySessions[index] = StudySession(
          id: session.id,
          buddyName: newBuddyName,
          subject: newSubject,
          date: session.date,
          time: newTime,
          color: session.color,
          avatarColor: session.avatarColor,
        );
      }
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Sessie bijgewerkt')));
  }
}

class StudySession {
  final String id;
  final String buddyName;
  final String subject;
  final DateTime date;
  final String time;
  final Color color;
  final Color avatarColor;

  StudySession({
    required this.id,
    required this.buddyName,
    required this.subject,
    required this.date,
    required this.time,
    required this.color,
    required this.avatarColor,
  });
}
