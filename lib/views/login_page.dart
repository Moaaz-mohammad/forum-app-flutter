import 'package:flutter/material.dart';
import 'package:forumapp/controllers/authentication.dart';
import 'package:forumapp/views/register_page.dart';
import 'package:forumapp/views/widgets/input_widget.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/state_manager.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthenticationController _authenticationController = Get.put(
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
                SizedBox(height: 120),
                Image.asset('assets/login_img.jpg', width: size * 0.5),
                Text(
                  'Login',
                  style: GoogleFonts.poppins(
                    fontSize: size * 0.080,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 40),
                InputWidget(
                  hintText: 'username',
                  controller: _usernameController,
                  getIcon: Icon(Icons.mail),
                  obscureText: false,
                ),
                SizedBox(height: 20),
                InputWidget(
                  hintText: 'Password',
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
                    await _authenticationController.login(
                      username: _usernameController.text.trim(),
                      password: _passwordController.text.trim(),
                    );
                  },
                  child: Obx(() {
                    return _authenticationController.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                            'Login',
                            style: GoogleFonts.poppins(
                              fontSize: size * 0.040,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          );
                  }),
                ),
                SizedBox(height: 10),
                GestureDetector(
                  onTap: () => {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (R) => RegisterPage()),
                    ),
                  },
                  child: Text(
                    'Register',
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
