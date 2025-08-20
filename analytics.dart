import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Analytics extends StatefulWidget {
  const Analytics({super.key});

  @override
  State<Analytics> createState() => _AnalyticsState();
}

class _AnalyticsState extends State<Analytics> {
  int totalFeedback = 0;
  double averageRating = 0;

  @override
  void initState() {
    super.initState();
    fetchAnalytics();
  }

  Future<void> fetchAnalytics() async {
    final snapshot = await FirebaseFirestore.instance.collection("feedbacks").get();

    if (snapshot.docs.isNotEmpty) {
      totalFeedback = snapshot.docs.length;

      double totalRating = 0;
      for (var doc in snapshot.docs) {
        totalRating += (doc["rating"] ?? 0).toDouble();
      }

      averageRating = totalRating / totalFeedback;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Analytics Dashboard"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Total Feedback Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const Icon(Icons.feedback, color: Colors.blue, size: 40),
                title: const Text("Total Feedback"),
                subtitle: Text("$totalFeedback"),
              ),
            ),
            const SizedBox(height: 15),

            // Average Rating Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const Icon(Icons.star, color: Colors.amber, size: 40),
                title: const Text("Average Rating"),
                subtitle: Text(averageRating.toStringAsFixed(1)),
              ),
            ),
            const SizedBox(height: 15),

            // Rating Distribution (Static for now, can connect Firestore later)
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Rating Distribution",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(5, (index) {
                        return Column(
                          children: [
                            Icon(Icons.star, color: Colors.amber),
                            Text("${index + 1} Star"),
                          ],
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
