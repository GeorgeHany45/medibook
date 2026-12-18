

import 'package:flutter/material.dart';
import 'package:medibook/contract/keys.dart';
import 'package:medibook/contract/service_scope.dart';
import 'package:medibook/screens/doctors_screen.dart';



class LoginScreen  extends StatefulWidget {

  const LoginScreen({super.key});

  @override
    State<LoginScreen> createState() => _LoginScreen();
}

class _LoginScreen extends State<LoginScreen>{

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _errorMessage;
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
  @override
    Widget build(BuildContext context) {
      return Scaffold(backgroundColor: const Color(0xFFF5F5F5),
        body: Padding(
          padding: const EdgeInsets.all(16),child :Center(child: SingleChildScrollView(
          child: Column(
            children: [
            const Icon(
            Icons.local_hospital_outlined,
            color: Color(0xFF00897B),
            size: 60,
          ),
              const SizedBox(height: 16),
            const Text(
              'MediBook',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF00897B),
              ),
            ),
              const SizedBox(height: 16),
            const Text(
              'Student ID: 22P0173',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF757575),
              ),
            ),
              const SizedBox(height: 16),
              Form(key : _formKey,
                  child:Column(
                    children: [
                      TextFormField(key:K.email, controller: _emailController ,decoration:InputDecoration(
                    labelText: 'Email',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(
                        color: Color(0xFF00897B),
                        width: 2,
                      ),
                    ),
                  ), validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Enter your email';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                        TextFormField(key:K.password,controller: _passwordController,decoration:  InputDecoration(
                          labelText: 'Password',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: Color(0xFF00897B),
                              width: 2,
                            ),
                          ),
                        ),  validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Enter your password';
                          }
                          return null;
                        },obscureText: true
                        ),
                      const SizedBox(height: 16),

                      ElevatedButton(
                        key: K.signIn,
                        onPressed: () async {
                          if (!_formKey.currentState!.validate()) {
                            return;
                          }

                          final email = _emailController.text.trim();
                          final password = _passwordController.text;
                          final auth = ServiceScope.of(context).auth;

                          setState(() {
                            _errorMessage = null;
                          });

                          try {
                            await auth.signIn(email, password);

                            if (!mounted) return;

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>  DoctorsScreen(),
                              ),
                            );
                          } catch (e) {
                            if (!mounted) return;

                            setState(() {
                              _errorMessage = e.toString();
                            });
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00897B),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text('Sign in'),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(key: K.register,onPressed: ()async {
                        if (!_formKey.currentState!.validate()) {
                          return;
                        }

                        final email = _emailController.text.trim();
                        final password = _passwordController.text;
                        final auth = ServiceScope.of(context).auth;

                        setState(() {
                          _errorMessage = null;
                        });

                        try {
                          await auth.register(email, password);

                          if (!mounted) return;

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>  DoctorsScreen(),
                            ),
                          );
                        } catch (e) {
                          if (!mounted) return;

                          setState(() {
                            _errorMessage = e.toString();
                          });
                        }
                      },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF00897B),
                            foregroundColor: Colors.white,
                            minimumSize: const Size(double.infinity, 48),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ), child: const Text('Create account')),
                      const SizedBox(height: 8),
                      if (_errorMessage != null)
                        Text(
                          _errorMessage!,
                          key: K.loginError,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 14,
                          ),
                        ),
                    ],
                  ) )
            ],
          ),
        ),
      )));

    }
}