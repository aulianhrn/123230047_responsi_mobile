import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String _userEmail = '';

  @override
  void initState() {
    super.initState();
    getEmail();
  }

  void getEmail() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _userEmail = prefs.getString('email') ?? '';
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFAF6),
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: const Color(0xFF102C57),
        foregroundColor: const Color(0xFFEADBC8),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              Icon(Icons.person),

              Text(_userEmail)
            ],

            
          ),
        )
      ),
    );
  }
}