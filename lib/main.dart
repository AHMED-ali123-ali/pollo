import 'package:flutter/material.dart';
import 'package:pollo_app/spalach.dart';


main(){
  runApp(myApp());
}
class myApp extends StatelessWidget {
  const myApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
    home:Spalach(),
    );
  }
}
