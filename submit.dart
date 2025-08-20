import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SubmitFeedback extends StatefulWidget {
  const SubmitFeedback({super.key});

  @override
  State<SubmitFeedback> createState() => _SubmitFeedbackState();
}

class _SubmitFeedbackState extends State<SubmitFeedback> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  int _rating = 0;

  Future<void>_submitFeedback()async{
    String title=_titleController.text.trim();
    String description=_descController.text.trim();


    if(title.isEmpty||description.isEmpty||_rating==0){
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Please fill all Fields"))
      );
      return;
    }

    try{
      await FirebaseFirestore.instance.collection("feedbacks").add({
        "title":title,
        "description":description,
        "rating":_rating,
        "timestamp":FieldValue.serverTimestamp()
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Feedback Submitted Successfully!")),
      );

     _titleController.clear();
     _descController.clear();
     setState(() {
       _rating=0;
     });
    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Submit Feedback"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: "Title / Subject",
                prefixIcon: Icon(Icons.subject),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _descController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Feedback Description",
                prefixIcon: Icon(Icons.feedback),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            const Text("Rating (1-5)"),
            Row(
              children: List.generate(5, (index) {
                return IconButton(
                  onPressed: () {
                    setState(() {
                      _rating = index + 1;
                    });
                  },
                  icon: Icon(
                    Icons.star,
                    color: index < _rating ? Colors.amber : Colors.grey,
                  ),
                );
              }),
            ),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitFeedback,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text(
                  "Submit",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
