import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDE5DD),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            const SizedBox(height: 10),

            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage("images/magee.png"),
            ),

            const SizedBox(height: 10),

            const Text(
              "Linda Magee",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.brown,
              ),
            ),

            const SizedBox(height: 20),

            buildCard(
              title: "About",
              headerColor: const Color(0xFFE8C77A),
              bodyColor: const Color(0xFFE8C77A),
              content: const Text(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
              ),
            ),

            buildCard(
              title: "History",
              headerColor: Colors.grey.shade300,
              bodyColor: Colors.grey.shade300,
              content: const Text(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit.\n\nLorem ipsum dolor sit amet, consectetur adipiscing elit.",
              ),
            ),

            buildCard(
              title: "Skill",
              headerColor: const Color(0xFFE8C77A),
              bodyColor: Colors.grey.shade300,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("HTML"),
                  SizedBox(height: 10),
                  Text("CSS"),
                  SizedBox(height: 10),
                  Text("Javascript"),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  static Widget buildCard({
    required String title,
    required Widget content,
    required Color headerColor,
    required Color bodyColor,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Column(
          children: [

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              color: headerColor,
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              color: bodyColor,
              child: content,
            ),
          ],
        ),
      ),
    );
  }
}