import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:icecream_website/Widgets/backgorund.dart';
import 'package:icecream_website/Widgets/customButton.dart';

class AddIceCreamCategories extends StatefulWidget {
  const AddIceCreamCategories({super.key});

  @override
  State<AddIceCreamCategories> createState() => _AddIceCreamCategoriesState();
}

class _AddIceCreamCategoriesState extends State<AddIceCreamCategories> {
  final TextEditingController categoryController = TextEditingController();
  List<String> categories = [];

  final docId = 'N4qSOLtqrRSUFSZNNTDo'; 

  @override
  void initState() {
    super.initState();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    final docRef = FirebaseFirestore.instance.collection('Categories').doc(docId);
    final snapshot = await docRef.get();
    if (snapshot.exists) {
      List<dynamic> items = snapshot.data()?['AllItems'] ?? [];
      setState(() {
        categories = List<String>.from(items);
      });
    }
  }

Future<void> addCategory(String category) async {
  if (category.isEmpty || categories.contains(category)) return;

  final docRef = FirebaseFirestore.instance.collection('Categories').doc(docId);
  final snapshot = await docRef.get();

  if (!snapshot.exists) {
    // Document doesn't exist, so create it
    await docRef.set({'AllItems': [category]});
  } else {
    // Document exists, update the list
    categories.add(category);
    await docRef.update({'AllItems': categories});
  }

  setState(() {
    categoryController.clear();
  });

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('تمت إضافة الصنف بنجاح')),
  );
}


  Future<void> removeCategory(String category) async {
    categories.remove(category);
    await FirebaseFirestore.instance.collection('Categories').doc(docId).update({
      'AllItems': categories,
    });

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم حذف الصنف')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFDDDE6),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Stack(
              children: [
                ImagesBackground(),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "إضافة صنف جديد",
                        style: TextStyle(
                          fontSize: 40,
                          color: Color(0xff6B3E26),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 40),
                      Container(
                        width: 500,
                        decoration: BoxDecoration(
                          color: const Color(0xffFDDDE6),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.pink.shade100),
                        ),
                        child: TextField(
                          controller: categoryController,
                          textDirection: TextDirection.rtl,
                          decoration: const InputDecoration(
                            contentPadding: EdgeInsets.symmetric(horizontal: 12),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: categories.map((cat) {
                          return Chip(
                            label: Text(cat, textDirection: TextDirection.rtl),
                            backgroundColor: Colors.pink[100],
                            deleteIcon: Icon(Icons.close, size: 18),
                            onDeleted: () => removeCategory(cat),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 40),
                      Button(
                        text: 'حفظ',
                        textColor: Colors.white,
                        buttonColor: const Color(0xffF472A7),
                        width: 350,
                        height: 54,
                        borderColor: const Color(0xffF472A7),
                        fontSize: 30,
                        func: () {
                          final newCategory = categoryController.text.trim();
                          addCategory(newCategory);
                        },
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
