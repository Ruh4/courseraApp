import 'package:calmemer/dashboard.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  final String email;
  final String password;
  final String firstName;

  LoginScreen({
    required this.email,
    required this.password,
    required this.firstName,
  });

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool showPassword = false;
  bool remember = false;

  final _formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // ✅ prefill email
    emailController.text = widget.email;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 61, 152, 195),

      body: Center(
        child: Container(
          width: 350,
          padding: EdgeInsets.all(20),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),

          child: Form(
            key: _formKey,

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                // ✅ ICON
                Icon(
                  Icons.account_circle,
                  size: 70,
                  color: Colors.blue,
                ),

                SizedBox(height: 10),

                // ✅ TITLE
                Text(
                  'Welcome Back!',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text('Please login to continue'),

                SizedBox(height: 30),

                // ✅ EMAIL FIELD
                TextFormField(
                  controller: emailController,

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email required';
                    }

                    if (!value.contains('@')) {
                      return 'Enter valid email';
                    }

                    return null;
                  },

                  decoration: InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),
                ),

                SizedBox(height: 15),

                // ✅ PASSWORD FIELD
                TextFormField(
                  controller: passwordController,
                  obscureText: !showPassword,

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password required';
                    }

                    return null;
                  },

                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(),

                    suffixIcon: IconButton(
                      icon: Icon(
                        showPassword
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),

                      onPressed: () {
                        setState(() {
                          showPassword = !showPassword;
                        });
                      },
                    ),
                  ),
                ),

                SizedBox(height: 10),

                // ✅ REMEMBER ME
                Row(
                  children: [
                    Checkbox(
                      value: remember,
                      onChanged: (v) {
                        setState(() {
                          remember = v!;
                        });
                      },
                    ),

                    Text(
                      'Remember Me',
                      style: TextStyle(
                        color: Colors.black45,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),

                // ✅ LOGIN BUTTON
                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          const Color.fromARGB(255, 84, 154, 211),

                      padding: EdgeInsets.symmetric(vertical: 15),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),

                    onPressed: () {

                      // ✅ VALIDATE FORM
                      if (_formKey.currentState!.validate()) {

                        // ✅ CHECK LOGIN
                        if (emailController.text == widget.email &&
                            passwordController.text == widget.password) {

                          // ✅ SUCCESS MESSAGE
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Login Successful'),
                            ),
                          );

                          // ✅ NAVIGATION
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DashboardScreen(
                                userName: widget.firstName,
                              ),
                            ),
                          );

                        } else {

                          // ❌ WRONG CREDENTIALS
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Invalid Email or Password'),
                            ),
                          );
                        }
                      }
                    },

                    child: Text(
                      'Login',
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
    );
  }
}