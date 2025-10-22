import 'package:flutter/material.dart';

import '../creat_account.dart';
import '../forget_password.dart';
import '../sussuful_home.dart';
class SignItem extends StatelessWidget {
  const SignItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset('assets/images/new.png'),
            SizedBox(height: 40),
            Text(
              'Sign in',
              style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold, color: Colors.pink),
            ),
            SizedBox(height: 20),
            Text(
              'Sign in to Register Account',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
            ),
            Padding(
              padding: const EdgeInsets.all(17.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Email',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.pink),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                decoration: InputDecoration(
                  hintText: 'Enter your Email',
                  hintStyle: TextStyle(fontSize: 18),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.pink, width: 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.email, color: Colors.black),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            // Password Field
            Padding(
              padding: const EdgeInsets.all(17.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Password',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.pink),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Enter your password',
                  hintStyle: TextStyle(fontSize: 18),
                  prefixIcon: Icon(Icons.password, color: Colors.black),
                  suffixIcon: Icon(Icons.visibility),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.pink, width: 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.pink, width: 2.5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => ForgetPassword()),
                      );
                    },
                    child: Text(
                      'Forget password?',
                      style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Colors.pink),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            // Sign Up Button
            Container(
              height: 80,
              width: 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF2196F3),
                    Color(0xFFFF4081),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_){
                    return SussufulHome();
                  }));
                },
                child: Text(
                  'Sign in',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Don’t have an account?',style: TextStyle(fontSize: 18,color:Colors.black),),
                SizedBox(
                  width: 8,
                ),
                FloatingActionButton(
                    elevation: 0,
                    backgroundColor: Colors.white,
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (_){
                        return CreatAccount();
                      }));
                    },child: Text('Sign up',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.pink),)),

              ],
            ),
            SizedBox(height: 20),
            Text(
              'Or sign up with',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Facebook Square Button
                Container(
                  width: 60,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {

                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      backgroundColor: Color(0xFF1877F2),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                    child: Icon(Icons.facebook, color: Colors.white, size: 30),
                  ),
                ),
                SizedBox(width: 25),
                // Google Square Button
                Container(
                  width: 60,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {

                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: BorderSide(color: Colors.grey.shade400)),
                    ),
                    child: Text(
                      'G',
                      style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 28),
                    ),
                  ),
                ),
              ],
            ),

          ],
        ),
      ),
    );
  }
}
