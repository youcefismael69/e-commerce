import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'login_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool _obscurePassword = true;

  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: SingleChildScrollView(
        child: SafeArea(
          child: Container(
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  TextFormField(
                    style: TextStyle(fontSize: 18),
                    decoration: InputDecoration(
                      labelText: 'Full Name',
                      fillColor: Colors.blue,
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person, color: Colors.blue),
            ),
validator: (value) {
                  if (value == null || value.isEmpty ) {
                    return 'Please enter your Full name';
                  }
                  return null;
            },
          ),
          SizedBox(height: 20,),
          TextFormField(
            style: TextStyle(fontSize: 18),
            decoration: InputDecoration(
              labelText: 'phone',fillColor: Colors.blue ,
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.phone, color: Colors.blue),
            ),
            validator: (value) {
                  if (value == null || value.isEmpty || value.length < 9) {
                    return 'Please enter your phone number';
                  }
                  return null;
            },
          ),SizedBox(height: 20,),
          TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email,color: Colors.blue,),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                    return 'Please enter a valid email address';
                  }
                  return null;
                }),
          
      




SizedBox(height: 20,),
          TextFormField(
            style: TextStyle(fontSize: 18),
            obscureText: _obscurePassword,
            decoration: InputDecoration(
              labelText: 'Password',fillColor: Colors.blue ,
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.lock, color: Colors.blue),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility : Icons.visibility_off,
                  color: Colors.blue,
                ),
                onPressed: () {
                   setState(() {
                    togglePasswordVisibility();
                   });
                },
              ),
            ),
            validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters long';
                  }
                  return null;
                },
              ),
SizedBox(height: 20,),
TextFormField(
            style: TextStyle(fontSize: 18),
            obscureText: _obscurePassword,
            decoration: InputDecoration(
              labelText: 'confirmation Password',fillColor: Colors.blue ,
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.lock, color: Colors.blue),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility : Icons.visibility_off,
                  color: Colors.blue,
                ),
                onPressed: () {
                   setState(() {
                    togglePasswordVisibility();
                   });
                },
              ),
            ),
            validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please confirm your password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),

SizedBox(height: 20,),
 
              ElevatedButton(
                onPressed: () {
                  if(formKey.currentState!.validate()) {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
                  }
                },
                child: Text('sign up'),
              ),

Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account?"),
                  TextButton(
                    onPressed: () {
                     Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen())); // Navigate to the login screen
                    },
                    child: Text('Log In', style: TextStyle(color: Colors.blue)),
                  ),
                ],
              )









            ],
          ),
        ),
      ),
    ),
  ),
  );
  }
}
