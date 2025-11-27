import 'package:flutter/material.dart';
import 'package:water_tracker_app/widget/AddWaterButtton.dart';

class Watertrackerapp extends StatefulWidget {
  const Watertrackerapp({super.key});

  @override
  State<Watertrackerapp> createState() => _WatertrackerappState();
}

class _WatertrackerappState extends State<Watertrackerapp> {
  int CurrentInTank = 0;
  final int goal = 2000;

  void waterAdd(int amount) {
    setState(() {
      CurrentInTank = (CurrentInTank + amount).clamp(0, goal);
    });
  }

  void resetWater() {
    setState(() {
      CurrentInTank = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    double progress = (CurrentInTank / goal).clamp(0.0, 1.0);
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 150, 210, 237),
      appBar: AppBar(
        title: const Text("Water Tracker"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Center(
              child: Container(
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.2),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ]),
                child: Column(
                  children: [
                    const Text(
                      "Todays InTank",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "$CurrentInTank LTR",
                      style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 115, 190, 247)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  // alignment: Alignment.center,
                  height: 150,
                  width: 150,
                  child: CircularProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey,
                    color: Colors.blueAccent,
                    strokeWidth: 10,
                  ),
                ),
                Text(
                  "${(progress * 100).toInt()}%",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 40,
            ),
            Wrap(
              children: [
                AddWaterButton(
                  amount: 200,
                  onClick: () => waterAdd(200),
                  icon: Icons.local_drink,
                ),
                AddWaterButton(
                  amount: 500,
                  onClick: () => waterAdd(500),
                  icon: Icons.local_drink,
                ),
                AddWaterButton(
                  amount: 1000,
                  onClick: () => waterAdd(1000),
                  icon: Icons.local_drink,
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            SizedBox(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: const LinearBorder(),
                    ),
                    onPressed: () => resetWater(),
                    child: const Text(
                      "Reset",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        // backgroundColor: Colors.blue,
                        color: Colors.white,
                      ),
                    )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
