import 'package:flutter/material.dart';
import 'package:forumapp/controllers/authentication.dart';
import 'package:forumapp/views/login_page.dart';
import 'package:forumapp/views/widgets/input_widget.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final AuthenticationController _authController = Get.put(
    AuthenticationController(),
  );

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 80),
                Image.asset('assets/login_img.jpg', width: size * 0.5),
                Text(
                  'Register',
                  style: GoogleFonts.poppins(
                    fontSize: size * 0.080,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 20),
                InputWidget(
                  hintText: 'Name',
                  controller: _nameController,
                  getIcon: Icon(Icons.person),
                  obscureText: false,
                ),
                SizedBox(height: 20),
                InputWidget(
                  hintText: 'Username',
                  controller: _usernameController,
                  getIcon: Icon(Icons.person),
                  obscureText: false,
                ),
                SizedBox(height: 20),
                InputWidget(
                  hintText: 'Email',
                  controller: _emailController,
                  getIcon: Icon(Icons.email),
                  obscureText: false,
                ),
                SizedBox(height: 20),
                InputWidget(
                  hintText: 'Create password',
                  getIcon: Icon(Icons.password),
                  controller: _passwordController,
                  obscureText: true,
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 10,
                    ),
                  ),
                  onPressed: () async {
                    await _authController.register(
                      name: _nameController.text.trim(),
                      username: _usernameController.text.trim(),
                      email: _emailController.text.trim(),
                      password: _passwordController.text.trim(),
                    );
                  },
                  child: Obx(() {
                    return _authController.isLoading.value
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            'Register',
                            style: GoogleFonts.poppins(
                              fontSize: size * 0.040,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          );
                  }),
                ),
                GestureDetector(
                  onTap: () => {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (R) => LoginPage()),
                    ),
                  },
                  child: Text(
                    'Login',
                    style: GoogleFonts.poppins(
                      fontSize: size * 0.040,
                      color: Colors.black,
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
