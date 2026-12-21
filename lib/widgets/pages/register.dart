import "package:flutter_svg/flutter_svg.dart";
import "package:material_ui/material_ui.dart";
// Make sure you import this at the very top of your file!
import 'package:flutter/gestures.dart';
import'package:practice_flutter/widgets/pages/login2.dart';


class Register1 extends StatefulWidget {
  const Register1({super.key});

  @override
  State<Register1> createState() => _Register1State();
}

class _Register1State extends State<Register1> {
  // Inside your State class:
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = false;
String _selectedCode = '+265';
final List<String> _countryCodes = ['+265', '+27', '+254', '+255', '+1', '+44'];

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

                
                Container(
                  padding: EdgeInsets.all(24),
                  width: double.infinity,

                  decoration: BoxDecoration(
                      color: Colors.white,
                    borderRadius: BorderRadius.circular(12)
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IconButton(
                        padding: EdgeInsets.zero,
                        constraints: BoxConstraints(),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                       icon: const Icon(Icons.keyboard_backspace, size: 29,)),
                      SizedBox(height: 12,),
                      Text('Sign up',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 33,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,


                      ),),
                      SizedBox(height: 12,),
                      RichText(
                        textAlign: TextAlign.center,

                          text: TextSpan(

                            style:
                              TextStyle(
                                color: Colors.grey.shade700,


                              ),
                            children: [
                              TextSpan(
                                text: 'Already have an account? ',
                              ),
                              TextSpan(
                                text: 'Sign in',
                                style: TextStyle(
                                  color: Colors.blue,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    // Navigate to the Login2 page
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => Login2()),
                                    );
                                  },
                              )
                            ]
                          ) ),
                      SizedBox(height: 11,),
                      Text('Full Name',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: Colors.grey,
                      ),),
                      SizedBox(height: 8,),
                      TextFormField(
                        keyboardType: TextInputType.text,

                        decoration: InputDecoration(
                          isDense: true, // Reduces the height of the TextFormField
                          contentPadding: const EdgeInsets.symmetric(vertical: 9, horizontal: 16),
                          hintText: 'John Doe',

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          prefixIcon: const Icon(Icons.person_outline_rounded),
                        ),
                      ),
                      SizedBox(height: 9,),
                      const Text(
                        'Email',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextFormField(  
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          isDense: true, // Reduces the height of the TextFormField
                          contentPadding: const EdgeInsets.symmetric(vertical: 9, horizontal: 16),
                          hintText: 'john.doe@example.com',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          prefixIcon: const Icon(Icons.email_outlined),
                        ),
                      ),
                      SizedBox(height: 9,),
                      const Text(
                        'Date of Birth',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: _dobController,
                        readOnly: true, // Prevents manual input
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime(2000), // Default date when the picker opens
                            firstDate: DateTime(1900), // Earliest date
                            lastDate: DateTime.now(), // Latest date
                          );

                          if (pickedDate != null) {
                            String formattedDate = "${pickedDate.day.toString().padLeft(2, '0')}/${pickedDate.month.toString().padLeft(2, '0')}/${pickedDate.year}";
                            setState(() {
                              _dobController.text = formattedDate; // Update the TextFormField with the selected date
                            });
                          }
                        },
                        keyboardType: TextInputType.datetime,
                        decoration: InputDecoration(
                          isDense: true, // Reduces the height of the TextFormField
                          contentPadding: const EdgeInsets.symmetric(vertical: 9, horizontal: 16),
                          hintText: 'DD/MM/YYYY',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          prefixIcon: const Icon(Icons.cake_outlined),
                          // Use suffixIcon (not suffix) so it stays vertically centered
                          suffixIcon:  Icon(
                            Icons.calendar_today_outlined),
                        ),
                      ),
                      SizedBox(height: 9,),
                     
                      const Text(
  'Phone Number',
  style: TextStyle(
    color: Colors.grey,
    fontSize: 15,
    fontWeight: FontWeight.w800,
  ),
),
const SizedBox(height: 10),
TextFormField(
  keyboardType: TextInputType.phone,
  decoration: InputDecoration(
    isDense: true,
    contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
    hintText: '999 123 456',
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
    ),
    // 1. Place the Country Code Dropdown inside prefixIcon
    prefixIcon: Padding(
      padding: const EdgeInsets.only(left: 12, right: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min, // Shrinks Row so it doesn't push hintText off-screen
        children: [
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedCode,
              isDense: true,
              icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 20),
              items: _countryCodes.map((String code) {
                return DropdownMenuItem<String>(
                  value: code,
                  child: Text(
                    code,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() {
                    _selectedCode = newValue;
                  });
                }
              },
            ),
          ),
          // 2. Thin vertical divider separating code from the phone number
          Container(
            height: 24,
            width: 1,
            color: Colors.grey.shade300,
            margin: const EdgeInsets.only(left: 8),
          ),
        ],
      ),
    ),
  ),
),
                       SizedBox(height: 9,),
                      const Text(
                        'Password ',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          isDense: true, // Reduces the height of the TextFormField
                          contentPadding: const EdgeInsets.symmetric(vertical: 9, horizontal: 16),
                          hintText: 'Enter your password',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          prefixIcon: const Icon(Icons.lock_outlined),
                          // Use suffixIcon (not suffix) so it stays vertically centered
                          suffixIcon:IconButton(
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
                      
                      SizedBox(height: 9,),
                      const Text(
                        'Confirm Password ',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          isDense: true, // Reduces the height of the TextFormField
                          contentPadding: const EdgeInsets.symmetric(vertical: 9, horizontal: 16),
                          hintText: 'Confirm your password',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          prefixIcon: const Icon(Icons.lock_outlined),
                          // Use suffixIcon (not suffix) so it stays vertically centered
                          suffixIcon:IconButton(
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
                            child: Text('Register',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 19,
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