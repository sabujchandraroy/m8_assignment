import 'package:flutter/material.dart';
import 'CustomWidget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      title: "Contact List",
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  /*   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController numberController = TextEditingController(); */
  List<Map<String, String>> contacts = [
    {"name": "Jawad", "phone": "01877-777777"},
    {"name": "Ferdous", "phone": "01673-777777"},
    {"name": "Hasan", "phone": "01745-777777"},
    {"name": "Hasan", "phone": "01745-777777"},
    {"name": "Hasan", "phone": "01745-777777"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF5D8DA4),
        centerTitle: true,
        title: const Text("Contact List"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              flex: 1,
              child: Form(
                //key: _formKey,
                child: Column(
                  children: [
                    // Name TextField
                    CustomTextField(
                      //controller: nameController,
                      labelText: "Hasan",
                      keyboardType: TextInputType.name,
                    ),
                    const SizedBox(height: 10),
                    // Number TextField
                    CustomTextField(
                      //controller: numberController,
                      labelText: "01745-777777",
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 15),
                    // Elevated Button
                    CustomButton(
                      text: "Add",
                      onPressed: () {
                        /*   if (_formKey.currentState!.validate()) {
                          // Add contact logic here
                          print("Name: ${nameController.text}");
                          print("Number: ${numberController.text}");
                          // Clear the text fields
                          nameController.clear();
                          numberController.clear(); */
                      },
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: ListView.builder(
                itemCount: contacts.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: const Color(0xFFF1F1F1),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: ListTile(
                      leading: const Icon(
                        Icons.person,
                        color: Colors.brown,
                        size: 35,
                      ),
                      title: Text(
                        contacts[index]["name"]!,
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      subtitle: Text(
                        contacts[index]["phone"]!,
                        style: const TextStyle(color: Colors.grey),
                      ),
                      trailing: const Icon(Icons.phone, color: Colors.blue),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
