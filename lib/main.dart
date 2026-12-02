import 'package:material_ui/material_ui.dart';
import 'package:windenergy/features/ui/pages/signin/signin_page.dart';
import 'package:windenergy/features/ui/pages/signup/signup_page.dart';

void main() {
  runApp(MaterialApp(
    title: "windenergy",
    home: Material(
      child: SignupPage(),
    ),
  ));
}