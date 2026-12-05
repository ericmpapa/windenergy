import 'package:material_ui/material_ui.dart';
import 'package:windenergy/features/ui/pages/add_turbine/add_turbine_page.dart';
import 'package:windenergy/features/ui/pages/pairing_code/pairing_code_page.dart';
import 'package:windenergy/features/ui/pages/signin/signin_page.dart';
import 'package:windenergy/features/ui/pages/signup/signup_page.dart';
import 'package:windenergy/features/ui/pages/turbines/turbines_page.dart';

void main() {
  runApp(MaterialApp(
    title: "windenergy",
    home: Material(
      child: PairingCodePage(),
    ),
  ));
}