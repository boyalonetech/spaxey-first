import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignupScreen extends StatefulWidget {
  final VoidCallback show;
  const SignupScreen(this.show, {super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final email = TextEditingController();
  FocusNode email_F = FocusNode();
  final password = TextEditingController();
  FocusNode password_F = FocusNode();
  final bio = TextEditingController();
  FocusNode bio_F = FocusNode();
  final username = TextEditingController();
  FocusNode username_F = FocusNode();
  final passwordConfirm = TextEditingController();
  FocusNode passwordConfirm_F = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(width: 96.w, height: 30.h), // reduced spacing
                  Center(
                    child: Column(
                      children: [
                        // Reduced image size
                        Image.asset("images/spaxeytext.png"),

                        SizedBox(height: 10.h),

                        Center(
                          child: CircleAvatar(
                            radius: 32.r,
                            backgroundColor: Colors.grey.shade200,
                            backgroundImage: AssetImage("images/profile.webp"),
                          ),
                        ),

                        SizedBox(height: 80.h), // reduced spacing
                        Textfield(
                          username,
                          Icons.person,
                          'Username',
                          username_F,
                        ),
                        SizedBox(height: 15.h),
                        Textfield(email, Icons.email, 'Email', email_F),
                        SizedBox(height: 15.h),
                        Textfield(bio, Icons.abc, 'Bio', bio_F),
                        SizedBox(height: 15.h),
                        Textfield(password, Icons.lock, 'Password', password_F),
                        SizedBox(height: 15.h),
                        Textfield(
                          passwordConfirm,
                          Icons.lock,
                          'Confirm Password',
                          passwordConfirm_F,
                        ),
                        SizedBox(height: 20.h),
                        SizedBox(height: 10.h),
                        Login(),
                        SizedBox(height: 10.h),
                        Have(widget.show),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 👇 Footer Section
            // Padding(
            //   padding: EdgeInsets.only(bottom: 15.h),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.center,
            //     children: [
            //       Text(
            //         "Powered by ",
            //         style: TextStyle(
            //           fontSize: 10.sp,
            //           color: Colors.grey,
            //           fontWeight: FontWeight.w500,
            //         ),
            //       ),
            //       Image.asset(
            //         "images/bat-bg.png", // 👈 put your small logo here
            //         height: 40.h,
            //         width: 40.w,
            //       ),
            //     ],
            //   ),
            // ),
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

Widget Have(VoidCallback show) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 15.w),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Already Have an account?",
          style: TextStyle(fontSize: 13.sp, color: Colors.grey),
        ),

        SizedBox(width: 5.w), // 👈 adds a little gap

        GestureDetector(
          onTap: show,
          child: Text(
            "Login",
            style: TextStyle(
              fontSize: 15.sp,
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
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
        color: const Color.fromARGB(255, 2, 115, 190),
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Center(
        child: Text(
          'Sign Up',
          style: TextStyle(
            color: Colors.white,
            fontSize: 19.sp,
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
    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
    child: Align(
      alignment: Alignment.centerLeft,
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
