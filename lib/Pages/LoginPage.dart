import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:icecream_website/Pages/Dashboard.dart';
import 'package:icecream_website/Widgets/backgorund.dart';
import 'package:icecream_website/Widgets/customButton.dart';
import 'package:icecream_website/Widgets/formatsHelper.dart';
import 'package:icecream_website/Widgets/loadingDialog.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
   final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

Future<void> LoginPageUser() async {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => LoadingDialog(), // your custom loading widget
  );

  try {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: emailController.text.trim(),
      password: passwordController.text,
    );

    Navigator.of(context).pop(); 

    Formatter.showToast('تم تسجيل الدخول بنجاح', Colors.green);
    Navigator.pushReplacement(context, MaterialPageRoute(
      builder: (context) => DashboardPage(),
    ));

  } on FirebaseAuthException catch (e) {
    Navigator.of(context).pop(); 

    String message = "حدث خطأ، حاول مجددًا";
    if (e.code == 'user-not-found') {
      message = 'لا يوجد مستخدم بهذا البريد الإلكتروني';
    } else if (e.code == 'wrong-password') {
      message = 'كلمة المرور غير صحيحة';
    }

    Formatter.showToast(message, Colors.red);
  } catch (e) {
    Navigator.of(context).pop(); // dismiss the dialog
    Formatter.showToast('حدث خطأ غير متوقع', Colors.red);
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFDDDE6),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: Center(
              child: Stack(
                children: [
               ImagesBackground(),
                  Center(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            SizedBox(
                              width: 150,
                              child: Image.asset("asset/Images/image 49.png"),
                            ),

                            SizedBox(
                              width: 150,
                              child: Image.asset("asset/Images/image 42.png"),
                            ),

                            SizedBox(
                              width: 150,
                              child: Image.asset("asset/Images/image 41.png"),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "آيس كريم",
                              style: TextStyle(
                                fontSize: 50,
                                fontFamily: "Cairo",
                                fontWeight: FontWeight.bold,
                                color: Color(0xffF472A7),
                              ),
                            ),
                            SizedBox(width: 10),
                            SizedBox(
                              height: 100,
                              width: 100,
                              child: Image.asset("asset/Images/image 51.png"),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),

                        Text(
                          "تسجيل الدخول",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w800,
                            fontFamily: "Cairo",
                            color: Color(0xff6B3E26),
                          ),
                        ),
                        SizedBox(height: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'البريد الإلكتروني',
                              style: TextStyle(
                                fontSize: 24,
                                color: Color(0xff6B3E26),
                                fontWeight: FontWeight.w600,
                              ),
                              textDirection: TextDirection.rtl,
                            ),
                            const SizedBox(height: 4),
                            Container(
                              width: 500,
                              decoration: BoxDecoration(
                                color: Color(0xffFDDDE6),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Color(0xffF472A7)),
                              ),
                              child:  TextField(
                                controller: emailController,
                                textDirection: TextDirection.rtl,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'كلمة المرور',
                              style: TextStyle(
                                fontSize: 24,
                                color: Color(0xff6B3E26),
                                fontWeight: FontWeight.w600,
                              ),
                              textDirection: TextDirection.rtl,
                            ),
                            const SizedBox(height: 4),
                            Container(
                              width: 500,
                              decoration: BoxDecoration(
                                color: Color(0xffFDDDE6),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Color(0xffF472A7)),
                              ),
                              child:  TextField(
                                
                                obscureText: true,
                                controller: passwordController,
                                textDirection: TextDirection.rtl,
                                decoration: InputDecoration(
                               
                            
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            const SizedBox(height: 48),
                        Button(
                                    text: "تسجيل الدخول",
                                    textColor: Colors.white,
                                    buttonColor: Color(0xffF472A7),
                                    width: 500,
                                    height: 54,
                                    borderColor: Color(0xffF472A7),
                                    fontSize: 30,
                                    func: LoginPageUser,
                                  ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }


}
