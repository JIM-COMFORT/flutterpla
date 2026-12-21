import "package:flutter_svg/flutter_svg.dart";
import "package:material_ui/material_ui.dart";
import 'package:google_fonts/google_fonts.dart';
// Make sure you import this at the very top of your file!
import 'package:flutter/gestures.dart';
import 'package:practice_flutter/widgets/pages/register.dart';


class Login2 extends StatefulWidget {
  const Login2({super.key});

  @override
  State<Login2> createState() => _Login2State();
}

class _Login2State extends State<Login2> {
  bool _obscurePassword = false; // State variable for the checkbox
  bool _rememberMe = false; // State variable for the checkbox
  final TextEditingController _passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Container(
      // 1. Apply the gradient to the outer Container
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,     // Where the gradient starts
          end: Alignment.bottomRight,   // Where the gradient ends
          colors: [

            Color(0xFF122FB1), // Top-left color (e.g., Soft Blue)
            Color(0xFF2EA2D5),
            Color(0xFF8AD3D6),
            // Bottom-right color (e.g., White)
          ],
        ),
      ),
      // 2. Make Scaffold transparent so the gradient is visible
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(
              left: 30,
              top: 40,
              right: 30,
              bottom: 30,

            ),
            child: Column(


              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                SizedBox(height: 17,),
                // ... your login screen widgets ...
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/images/Vectorlight.svg',
                      width: 22,
                      height: 29,
                    ),
                    SizedBox(width: 9,),
                    Text(
                      'Logoipsum',
                      style: GoogleFonts.afacad(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.5,
                        color: Colors.white,
                      )),
                  ],
                ),
                SizedBox(height: 32,),
                Container(
                  padding: EdgeInsets.all(24),
                  width: double.infinity,

                  decoration: BoxDecoration(
                      color: Colors.white,
                    borderRadius: BorderRadius.circular(12)
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text('Login',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,


                      ),),
                      RichText(
                        textAlign: TextAlign.center,

                          text: TextSpan(

                            style:
                              TextStyle(
                                color: Colors.grey.shade700,


                              ),
                            children: [
                              TextSpan(
                                text: 'Dont have an account? ',
                              ),
                              TextSpan(
                                text: 'Sign up',
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    // Navigate to the Register1 page
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => Register1()),
                                    );
                                  },
                              )
                            ]
                          ) ),
                      SizedBox(height: 12,),
                      Text('Email',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: Colors.grey,
                      ),),
                      SizedBox(height: 8,),
                      TextFormField(
                        keyboardType: TextInputType.emailAddress,

                        decoration: InputDecoration(
                          hintText: 'jimson@fake.com',

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          prefixIcon: const Icon(Icons.email_outlined),
                        ),
                      ),
                      SizedBox(height: 9,),
                      const Text(
                        'Password',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword, // Use the state variable to control visibility
                        
                        decoration: InputDecoration(
                          hintText: '*************',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          prefixIcon: const Icon(Icons.lock_outline_rounded),
                          // Use suffixIcon (not suffix) so it stays vertically centered
                          suffixIcon: IconButton(
                            icon: Icon(_obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ),
                        
                      ),
                      SizedBox(height: 18,),
                      Row(
                        children: [
                          // 1. Compact Checkbox (or remove extra padding on IconButton)
                          Checkbox(
                            value: _rememberMe,
                            onChanged: (bool? newValue) {
                              setState(() {
                                _rememberMe = newValue ?? false;
                              });
                            },
                          ),
                          // 2. "Remember me" text
                          const Text(
                            'Remember me',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),

                          // 2. Pushes "Forgot Password?" all the way to the right edge
                          const Spacer(),

                          // 3. Clickable "Forgot Password?"
                          GestureDetector(
                            onTap: () {
                              // Handle forgot password tap
                            },
                            child: const Text(
                              'Forgot Password?',
                              style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 18,),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(onPressed: (){},
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue.shade700,

                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                )

                            ),
                            child: Text('Log in',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 25,
                              ),)),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: Colors.grey.shade500,
                              thickness: 1,
                            ),
                          ),

                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              'Or',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 19,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),

                          Expanded(
                            child: Divider(
                              color: Colors.grey.shade500,
                              thickness: 1,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // Handle Google sign-in
                          },
                          icon: SvgPicture.asset(
                            'assets/images/google.svg',
                            width: 22,
                            height: 22,
                          ),
                          // 2. Button text
                          label: const Text(
                            'Continue with Google',
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white,
                            side: BorderSide(color: Colors.grey.shade400, width: 1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20,),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // Handle Google sign-in
                          },
                          icon: SvgPicture.asset(
                            'assets/images/Facebook.svg',
                            width: 22,
                            height: 22,
                          ),
                          // 2. Button text
                          label: const Text(
                            'Continue with Facebook',
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white,
                            side: BorderSide(color: Colors.grey.shade400, width: 1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),
                      ),


                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}