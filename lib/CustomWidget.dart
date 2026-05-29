import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {

  //final TextEditingController controller;
  final String labelText;
  final TextInputType keyboardType;

  const CustomTextField({
    super.key,
    //required this.controller,
    required this.labelText,
    required this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      //controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: labelText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
        ),
      ),
    );
  }
}

// Custom Elevated Button Class
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 40,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF5D8DA4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

/* class CustomListTile extends StatelessWidget {
  final String name;
  final String number;
  final VoidCallback onCall;

  const CustomListTile({
    super.key,
    required this.name,
    required this.number,
    required this.onCall,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: const Color(0xFFE9ECEF),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),

      leading: const CircleAvatar(
        backgroundColor: Color(0xFFE9ECEF),
        child: Icon(
          Icons.person,
          color: Colors.grey,
        ),
      ),

      title: Text(name),
      subtitle: Text(number),

      trailing: IconButton(
        icon: const Icon(Icons.phone, color: Colors.blue),
        onPressed: onCall,
      ),
    );
  }
} */