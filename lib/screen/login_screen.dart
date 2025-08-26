import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  FocusNode email_F = FocusNode();
  final password = TextEditingController();
  FocusNode password_F = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(width: 96.w, height: 60.h), // reduced spacing
            Center(
              child: Column(
                children: [
                  // Reduced image size
                  Image.asset(
                    "images/spaxey.png",
                    width: 230.w, // reduced width
                    height: 230.h, // reduced height
                    fit: BoxFit.contain,
                  ),
                  SizedBox(height: 80.h), // reduced spacing
                  Textfield(email, Icons.email, 'Email', email_F),
                  SizedBox(height: 15.h),
                  Textfield(password, Icons.lock, 'Password', password_F),
                  SizedBox(height: 10.h),
                  Forgot(),
                  SizedBox(height: 10.h),
                  Login(),
                  SizedBox(height: 10.h),
                  Have(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget Textfield(
    TextEditingController controller,
    IconData icon,
    String type,
    FocusNode focusNode,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Container(
        height: 44.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: TextField(
            style: TextStyle(fontSize: 18.sp, color: Colors.grey),
            controller: controller,
            focusNode: focusNode,
            decoration: InputDecoration(
              hintText: type,
              prefixIcon: Icon(
                icon,
                color: focusNode.hasFocus ? Colors.black : Colors.grey,
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 15.w,
                vertical: 15.h,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(color: Colors.grey, width: 2.w),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(color: Colors.blue, width: 2.w),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget Have() {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 15.w),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account?",
          style: TextStyle(fontSize: 13.sp, color: Colors.grey),
        ),

        SizedBox(width: 5.w), // 👈 adds a little gap

        Text(
          "Signup",
          style: TextStyle(
            fontSize: 15.sp,
            color: Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}

Widget Login() {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 10.w),
    child: Container(
      alignment: Alignment.center,
      width: double.infinity,
      height: 44.h,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 3, 3, 3),
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Center(
        child: Text(
          'Login',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  );
}

Widget Forgot() {
  // Forgot Password
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 20.w),
    child: Align(
      alignment: Alignment.centerLeft, // 👈 moves it to the left
      child: Text(
        'Forgot Your Password?',
        style: TextStyle(
          fontSize: 13.sp,
          color: Colors.blue,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}
