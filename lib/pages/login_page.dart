import 'package:flutter/material.dart';
import 'package:responsi_123230037/pages/main_nav.dart';
import 'package:responsi_123230037/pages/regis_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailcontroller = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isVisible = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  void _checkLogin() async {
    final loginData = await SharedPreferences.getInstance();
    final isLoggedIn = loginData.getBool('loginData') ?? false;

    if (isLoggedIn && mounted) {
      Navigator.pushReplacement(context, 
        MaterialPageRoute(builder: (context) => const MainNav())
      );
    }
  }

  void _login() async {
    final email = _emailcontroller.text.trim();
    final password = _passwordController.text.trim();

    final prefs = await SharedPreferences.getInstance();

    final savedEmail = prefs.getString('email');
    final savedPassword = prefs.getString('password');

    if (email == savedEmail && password == savedPassword) {
      await prefs.setBool("loginData", true);

      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const MainNav()),
          (route) => false,
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Username atau Password Salah!'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text("Login page"),

                  SizedBox(height: 16),

                  Text("Email"),
                  _emailField(),

                  SizedBox(height: 16),

                  Text("Password"),
                  _passwordField(),


                  SizedBox(height: 16),

                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: _login, 
                        child: Text("Login")
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const RegisterPage(),
                            ),
                          );
                        },
    
                        child: const Text(
                          "Daftar",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF102C57),
                          ),
                        ),
                      ),
                    ],
                  )
                  
                ],
              )
            ),
          ),
        ) 
      ),
    );
  }

  Widget _emailField() {
    return TextField(
      controller: _emailcontroller,
      decoration: InputDecoration(
        hintText: 'Masukkan Username',
        filled: true,
        fillColor: Colors.white,

        prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFF102C57)),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF102C57), width: 1.5),
        ),

        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }

  Widget _passwordField() {
    return TextField(
      controller: _passwordController,
      obscureText: !_isVisible,
      enabled: !_isLoading,
      decoration: InputDecoration(
        hintText: '********',
        filled: true,
        fillColor: Colors.white,

        prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF102C57)),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF102C57), width: 1.5),
        ),

        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),

        suffixIcon: IconButton(
          icon: Icon(
            _isVisible ? Icons.visibility : Icons.visibility_off,
            color: Colors.grey,
          ),
          onPressed: _isLoading
              ? null
              : () {
                  setState(() {
                    _isVisible = !_isVisible;
                  });
                },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailcontroller.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}