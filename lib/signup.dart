import 'package:calmemer/loginScreen.dart';
import 'package:calmemer/models/gender.dart';
import 'package:calmemer/utils/validator.dart';
import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final _formKey = GlobalKey<FormState>();

  // ✅ Controllers
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String name = '';
  String email = '';
  String password = '';
  String confirmPassword = '';

  Gender? gender;

  // ✅ Check form validity
  bool isFormValid() {
    return name.isNotEmpty &&
        email.isNotEmpty &&
        password.isNotEmpty &&
        confirmPassword.isNotEmpty &&
        gender != null &&
        password == confirmPassword;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          // ✅ Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/bg.png',
              fit: BoxFit.cover,
            ),
          ),

          // ✅ Dark Overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.7),
                ],
              ),
            ),
          ),

          // ✅ Form UI
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20),

              child: Container(
                width: 400,
                padding: EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Form(
                  key: _formKey,

                  // ✅ Real-time validation
                  autovalidateMode:
                      AutovalidateMode.onUserInteraction,

                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      // ✅ Title
                      Text(
                        'Create Account',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      SizedBox(height: 25),

                      // ✅ Full Name
                      buildField(
                        'Full Name',
                        Icons.person,
                        (v) {
                          setState(() {
                            name = v;
                          });
                        },
                        controller: _nameController,
                      ),

                      SizedBox(height: 15),

                      // ✅ Email
                      buildField(
                        'Email',
                        Icons.email,
                        (v) {
                          setState(() {
                            email = v;
                          });
                        },
                        controller: _emailController,
                        validator: Validator.email,
                      ),

                      SizedBox(height: 15),

                      // ✅ Password
                      buildField(
                        'Password',
                        Icons.lock,
                        (v) {
                          setState(() {
                            password = v;
                          });
                        },
                        controller: _passwordController,
                        obscure: true,
                        validator: Validator.password,
                      ),

                      SizedBox(height: 15),

                      // ✅ Confirm Password
                      buildField(
                        'Confirm Password',
                        Icons.lock_outline,
                        (v) {
                          setState(() {
                            confirmPassword = v;
                          });
                        },
                        controller: _confirmPasswordController,
                        obscure: true,

                        validator: (v) {
                          if (v == null || v.isEmpty) {
                            return 'Confirm password required';
                          }

                          if (v != password) {
                            return 'Passwords do not match';
                          }

                          return null;
                        },
                      ),

                      SizedBox(height: 15),

                      // ✅ Gender Dropdown
                      DropdownButtonFormField<Gender>(
                        value: gender,

                        dropdownColor: Colors.grey[800],

                        decoration: inputDecoration(
                          'Select Gender',
                          Icons.people,
                        ),

                        items: Gender.values.map((g) {
                          return DropdownMenuItem(
                            value: g,

                            child: Text(
                              g.name.toUpperCase(),
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          );
                        }).toList(),

                        onChanged: (val) {
                          setState(() {
                            gender = val;
                          });
                        },

                        validator: (v) {
                          if (v == null) {
                            return 'Select gender';
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 25),

                      // ✅ Register Button
                      SizedBox(
                        width: double.infinity,

                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,

                            padding: EdgeInsets.symmetric(
                              vertical: 15,
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(12),
                            ),
                          ),

                          // ✅ Disable until valid
                          onPressed: isFormValid()
                              ? () {

                                  if (_formKey.currentState!
                                      .validate()) {

                                    // ✅ Success Message
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Signup Successful',
                                        ),
                                      ),
                                    );

                                    // ✅ Navigate to Login
                                    Navigator.push(
                                      context,

                                      MaterialPageRoute(
                                        builder: (_) => LoginScreen(
                                          email: email,
                                          password: password,
                                          firstName: name,
                                        ),
                                      ),
                                    );
                                  }
                                }
                              : null,

                          child: Text(
                            'Register',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Reusable TextField
  Widget buildField(
    String hint,
    IconData icon,
    Function(String) onChanged, {
    bool obscure = false,
    String? Function(String?)? validator,
    TextEditingController? controller,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: validator,
      onChanged: onChanged,

      style: TextStyle(color: Colors.white),

      decoration: inputDecoration(hint, icon),
    );
  }

  // ✅ Common Decoration
  InputDecoration inputDecoration(
    String hint,
    IconData icon,
  ) {
    return InputDecoration(
      prefixIcon: Icon(
        icon,
        color: Colors.white,
      ),

      hintText: hint,

      hintStyle: TextStyle(
        color: Colors.white70,
      ),

      filled: true,

      fillColor: Colors.white.withOpacity(0.2),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),

        borderSide: BorderSide(
          color: Colors.white54,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),

        borderSide: BorderSide(
          color: Colors.blue,
          width: 2,
        ),
      ),
    );
  }
}