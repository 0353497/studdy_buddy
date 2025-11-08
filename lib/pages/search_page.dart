import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String searchQuery = '';
  String activeFilter = '';
  int selectedCardIndex = -1;

  final List<Person> allBuddies = [
    Person(
      name: 'Emma de Vries',
      vakken: ['Wiskunde', 'Natuurkunde'],
      afstand: 0.5,
      isOnline: true,
      beschikbaarheid: [TimeOfDay.now()],
      profielFoto: 'E',
      woonPlaats: 'Amsterdam',
    ),
    Person(
      name: 'Lars Janssen',
      vakken: ['Informatica', 'Wiskunde'],
      afstand: 1.2,
      isOnline: false,
      beschikbaarheid: [TimeOfDay(hour: 18, minute: 0)],
      profielFoto: 'L',
      woonPlaats: 'Utrecht',
    ),
    Person(
      name: 'Sophie Bakker',
      vakken: ['Biologie', 'Scheikunde'],
      afstand: 2.1,
      isOnline: true,
      beschikbaarheid: [
        TimeOfDay(hour: 14, minute: 0),
        TimeOfDay(hour: 16, minute: 0),
      ],
      profielFoto: 'S',
      woonPlaats: 'Rotterdam',
    ),
    Person(
      name: 'Tim van der Berg',
      vakken: ['Geschiedenis', 'Nederlands'],
      afstand: 0.8,
      isOnline: false,
      beschikbaarheid: [
        TimeOfDay(hour: 9, minute: 0),
        TimeOfDay(hour: 17, minute: 0),
      ],
      profielFoto: 'T',
      woonPlaats: 'Den Haag',
    ),
    Person(
      name: 'Maya Patel',
      vakken: ['Wiskunde', 'Informatica'],
      afstand: 1.5,
      isOnline: true,
      beschikbaarheid: [TimeOfDay.now()],
      profielFoto: 'M',
      woonPlaats: 'Eindhoven',
    ),
  ];

  List<Person> get filteredBuddies {
    List<Person> filtered = allBuddies;
    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (person) =>
                person.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
                person.vakken.any(
                  (vak) =>
                      vak.toLowerCase().contains(searchQuery.toLowerCase()),
                ),
          )
          .toList();
    }

    switch (activeFilter) {
      case 'zelfde vak':
        filtered = filtered
            .where(
              (person) => person.vakken.any(
                (vak) =>
                    ['Wiskunde', 'Natuurkunde', 'Informatica'].contains(vak),
              ),
            )
            .toList();
        break;
      case 'in de buurt':
        filtered = filtered.where((person) => person.afstand <= 1.0).toList();
        break;
      case 'beschikbaar nu':
        final now = TimeOfDay.now();
        filtered = filtered
            .where(
              (person) =>
                  person.isOnline &&
                  person.beschikbaarheid.any(
                    (tijd) =>
                        (tijd.hour == now.hour &&
                            tijd.minute <= now.minute + 30) ||
                        (tijd.hour == now.hour + 1 && now.minute >= 30),
                  ),
            )
            .toList();
        break;
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    if (selectedCardIndex != -1) {
      return SearchDetailView(person: allBuddies[selectedCardIndex]);
    }

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        spacing: 12,
        children: [
          Text(
            "Buddy Finder",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SearchBar(
            hintText: "Zoek op naam of vak...",
            hintStyle: WidgetStatePropertyAll(
              TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            backgroundColor: WidgetStatePropertyAll(Color(0xff248be8)),
            onChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
          ),
          Row(
            spacing: 12,
            children: [
              Text("Filters:"),
              Expanded(
                child: SizedBox(
                  height: 50,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      spacing: 12,
                      children: [
                        OwnFilterButton(
                          text: "Zelfde vak",
                          isActive: activeFilter == 'zelfde vak',
                          onPressed: () {
                            setState(() {
                              activeFilter = activeFilter == 'zelfde vak'
                                  ? ''
                                  : 'zelfde vak';
                            });
                          },
                        ),
                        OwnFilterButton(
                          text: "In de buurt",
                          isActive: activeFilter == 'in de buurt',
                          onPressed: () {
                            setState(() {
                              activeFilter = activeFilter == 'in de buurt'
                                  ? ''
                                  : 'in de buurt';
                            });
                          },
                        ),
                        OwnFilterButton(
                          text: "Beschikbaar nu",
                          isActive: activeFilter == 'beschikbaar nu',
                          onPressed: () {
                            setState(() {
                              activeFilter = activeFilter == 'beschikbaar nu'
                                  ? ''
                                  : 'beschikbaar nu';
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: filteredBuddies.isEmpty
                ? Center(
                    child: Text(
                      'Geen buddies gevonden',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: filteredBuddies.length,
                    itemBuilder: (context, index) {
                      final person = filteredBuddies[index];
                      return BuddyCard(
                        person: person,
                        onSendRequest: () => setState(() {
                          selectedCardIndex = index;
                        }),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class BuddyCard extends StatelessWidget {
  final Person person;
  final VoidCallback onSendRequest;

  const BuddyCard({
    super.key,
    required this.person,
    required this.onSendRequest,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onSendRequest,
      child: Card(
        margin: EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Color(0xff43cb7f),
                child: Text(
                  person.profielFoto,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          person.name,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Vakken: ${person.vakken.join(', ')}',
                      style: TextStyle(color: Colors.grey[600], fontSize: 14),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Beschikbaar: ${person.beschikbaarheid.map((tijd) => "${tijd.hour.toString().padLeft(2, '0')}:${tijd.minute.toString().padLeft(2, '0')}").join(', ')}',
                      style: TextStyle(
                        color: person.isOnline ? Colors.green : Colors.orange,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  Text(
                    person.isOnline ? "online" : "offline",
                    style: TextStyle(
                      color: person.isOnline ? Colors.green : Colors.red,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '${person.afstand} km',
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OwnFilterButton extends StatelessWidget {
  const OwnFilterButton({
    super.key,
    required this.text,
    this.isActive = false,
    this.onPressed,
  });

  final String text;
  final bool isActive;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: ButtonStyle(
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        backgroundColor: WidgetStatePropertyAll(
          isActive ? Color(0xff1a6bb8) : Color(0xff248be8),
        ),
        foregroundColor: WidgetStatePropertyAll(Colors.white),
        side: WidgetStatePropertyAll(
          isActive ? BorderSide(color: Colors.white, width: 2) : null,
        ),
      ),
      onPressed: onPressed,
      child: Text(text),
    );
  }
}

class Person {
  final String name;
  final List<String> vakken;
  final double afstand;
  final bool isOnline;
  final List<TimeOfDay> beschikbaarheid;
  final String profielFoto;
  final String woonPlaats;

  Person({
    required this.name,
    required this.vakken,
    required this.afstand,
    required this.isOnline,
    required this.beschikbaarheid,
    required this.profielFoto,
    required this.woonPlaats,
  });
}

class SearchDetailView extends StatelessWidget {
  const SearchDetailView({super.key, required this.person});
  final Person person;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xfff43cb7f),
            ),
            child: Transform.translate(
              offset: Offset(-12, 0),
              child: Icon(Icons.person, color: Color(0xff11a662), size: 144),
            ),
          ),
          Text(
            person.name,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text("${person.woonPlaats} ${person.afstand} km"),
          Divider(height: 2, color: Color(0xff248be8)),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 12,
                  children: [
                    Text(
                      "Vakken",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ...person.vakken.map((vak) => Text(vak)),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 12,
                  children: [
                    Text(
                      "Beschikbaarheid",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ...person.beschikbaarheid.map(
                      (tijd) => Text(
                        "${tijd.hour.toString().padLeft(2, '0')}:${tijd.minute.toString().padLeft(2, '0')}",
                      ),
                    ),
                  ],
                ),

                Center(
                  child: SizedBox(
                    height: 50,
                    width: 200,
                    child: TextButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(
                          Color(0xff248be8),
                        ),
                        foregroundColor: WidgetStatePropertyAll(Colors.white),
                        shape: WidgetStatePropertyAll(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(12),
                          ),
                        ),
                      ),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            final String randomQuote =
                                "Ready to find your study buddy?";

                            return Dialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                                side: BorderSide(
                                  color: Color(0xff11a662),
                                  width: 2,
                                ),
                              ),
                              backgroundColor: Color(0xff43cb7f),
                              child: Container(
                                width: MediaQuery.sizeOf(context).width - 100,
                                height: MediaQuery.sizeOf(context).height - 300,
                                padding: EdgeInsets.all(24),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Text(
                                      randomQuote,
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    SizedBox(height: 16),
                                    Text(
                                      DateTime.now().toLocal().toString().split(
                                        ' ',
                                      )[0],
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      TimeOfDay.now().format(context),
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: Text("Stuur buddy verzoek"),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
