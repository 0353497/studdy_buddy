import 'package:flutter/material.dart';
import '../models/person.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late Person _person;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _profileTextController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  bool _isEditingSettings = false;

  final List<String> _weekDays = [
    'Maandag',
    'Dinsdag',
    'Woensdag',
    'Donderdag',
    'Vrijdag',
    'Zaterdag',
    'Zondag',
  ];

  @override
  void initState() {
    super.initState();
    _person = Person(
      name: 'naam',
      subjects: ['Vak 1', 'Vak 2', 'Vak 3', 'Vak 4'],
      availability: {
        'Maandag': '14:00 - 17:00',
        'Dinsdag': '19:00 - 21:00',
        'Zondag': '11:00 - 16:00',
      },
      profileText: '',
    );
    _nameController.text = _person.name;
    _profileTextController.text = _person.profileText ?? '';
  }

  void _addSubject() {
    if (_subjectController.text.isNotEmpty) {
      setState(() {
        _person.subjects.add(_subjectController.text);
        _subjectController.clear();
      });
    }
  }

  void _removeSubject(int index) {
    setState(() {
      _person.subjects.removeAt(index);
    });
  }

  void _showTimePickerDialog(String day) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        TimeOfDay? startTime;
        TimeOfDay? endTime;

        return AlertDialog(
          title: Text('Beschikbaarheid voor $day'),
          content: StatefulBuilder(
            builder: (context, setDialogState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Text('Van: '),
                      TextButton(
                        onPressed: () async {
                          final time = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay(hour: 9, minute: 0),
                          );
                          if (time != null) {
                            setDialogState(() => startTime = time);
                          }
                        },
                        child: Text(
                          startTime?.format(context) ?? 'Selecteer tijd',
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text('Tot: '),
                      TextButton(
                        onPressed: () async {
                          final time = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay(hour: 17, minute: 0),
                          );
                          if (time != null) {
                            setDialogState(() => endTime = time);
                          }
                        },
                        child: Text(
                          endTime?.format(context) ?? 'Selecteer tijd',
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  _person.availability.remove(day);
                });
                Navigator.pop(context);
              },
              child: Text('Verwijderen'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Annuleren'),
            ),
            TextButton(
              onPressed: () {
                if (startTime != null && endTime != null) {
                  setState(() {
                    _person.availability[day] =
                        '${startTime!.format(context)} - ${endTime!.format(context)}';
                  });
                }
                Navigator.pop(context);
              },
              child: Text('Opslaan'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Profiel',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.grey[300],
                  child: Icon(Icons.person, size: 30, color: Colors.grey[600]),
                ),
              ],
            ),

            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isEditingSettings = !_isEditingSettings;
                    });
                  },
                  child: Text(
                    'wijzig instellingen',
                    style: TextStyle(
                      fontSize: 16,
                      color: _isEditingSettings
                          ? Colors.blue
                          : Colors.grey[600],
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
                Container(
                  width: 100,
                  child: TextField(
                    controller: _nameController,
                    style: TextStyle(fontSize: 16),
                    decoration: InputDecoration(
                      border: UnderlineInputBorder(),
                      isDense: true,
                    ),
                    onChanged: (value) {
                      _person.name = value;
                    },
                  ),
                ),
              ],
            ),

            SizedBox(height: 40),

            Text(
              'Mijn vakken',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            SizedBox(height: 20),

            ..._person.subjects.asMap().entries.map((entry) {
              int index = entry.key;
              String subject = entry.value;
              return Padding(
                padding: EdgeInsets.only(bottom: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(subject, style: TextStyle(fontSize: 16)),
                    if (_isEditingSettings)
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _removeSubject(index),
                      ),
                  ],
                ),
              );
            }),

            if (_isEditingSettings) ...[
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _subjectController,
                      decoration: InputDecoration(
                        hintText: 'Nieuw vak toevoegen',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _addSubject,
                    child: Text('Toevoegen'),
                  ),
                ],
              ),
            ],

            SizedBox(height: 40),

            Text(
              'Mijn beschikbaarheid',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            SizedBox(height: 20),

            ..._weekDays.map((day) {
              bool hasAvailability = _person.availability.containsKey(day);
              return Padding(
                padding: EdgeInsets.only(bottom: 15),
                child: InkWell(
                  onTap: _isEditingSettings
                      ? () => _showTimePickerDialog(day)
                      : null,
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          hasAvailability
                              ? '$day tussen ${_person.availability[day]}'
                              : '$day - niet beschikbaar',
                          style: TextStyle(
                            fontSize: 16,
                            color: hasAvailability ? Colors.black : Colors.grey,
                          ),
                        ),
                        if (_isEditingSettings)
                          Icon(Icons.edit, color: Colors.blue),
                      ],
                    ),
                  ),
                ),
              );
            }),

            SizedBox(height: 40),

            Text(
              'Profieltekst (optioneel)',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            SizedBox(height: 10),

            Text(
              '"Zo leer ik het liefst…"',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontStyle: FontStyle.italic,
              ),
            ),

            SizedBox(height: 15),

            if (_isEditingSettings)
              TextField(
                controller: _profileTextController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText:
                      'Vertel iets over jezelf en hoe je het liefst leert...',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  _person.profileText = value;
                },
              )
            else if (_person.profileText != null &&
                _person.profileText!.isNotEmpty)
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  _person.profileText!,
                  style: TextStyle(fontSize: 16),
                ),
              )
            else
              Text(
                'Geen profieltekst toegevoegd',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                  fontStyle: FontStyle.italic,
                ),
              ),

            if (_isEditingSettings) ...[
              SizedBox(height: 30),

              Center(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Profiel opgeslagen!')),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff248be8),
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  ),
                  child: Text(
                    'Profiel opslaan',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _profileTextController.dispose();
    _subjectController.dispose();
    super.dispose();
  }
}
