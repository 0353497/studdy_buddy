import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Text(
                "Verzoeken",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              PlanContainer(),
            ],
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Row(
                spacing: 12,
                children: [
                  Text(
                    "Planner",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text("vandaag en morgen"),
                ],
              ),
              PlanContainer(),
            ],
          ),
        ],
      ),
    );
  }
}

class PlanContainer extends StatelessWidget {
  const PlanContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xff43cb7f),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(width: 5, color: Color(0xff11a662)),
      ),
      padding: EdgeInsets.all(8),
      height: 120,
      width: double.maxFinite,
      child: Row(
        children: [
          Row(
            spacing: 12,
            children: [
              Container(
                width: 70,
                height: 70,
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xff248be8),
                ),
                //transform so it centers bc the size is bigger
                child: Transform.translate(
                  offset: Offset(-10, 0),
                  child: Icon(Icons.person, color: Color(0xff005091), size: 90),
                ),
              ),
              Column(
                spacing: 12,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Naam", style: TextStyle(color: Colors.white)),
                  Text("Vak", style: TextStyle(color: Colors.white)),
                ],
              ),
              SizedBox(),
            ],
          ),
        ],
      ),
    );
  }
}
