import 'package:material_ui/material_ui.dart' hide BackButton;
import 'package:windenergy/features/ui/core/themes/default.dart';
import 'package:windenergy/features/ui/core/widgets/custom_buttons.dart';
import 'package:windenergy/features/ui/core/widgets/custom_form_label.dart';
import 'package:windenergy/features/ui/core/widgets/custom_text_button.dart';
import 'package:windenergy/features/ui/core/widgets/custom_text_form_field.dart';
import 'package:windenergy/features/ui/core/widgets/headers.dart';
import 'package:windenergy/features/ui/core/widgets/hint_labels.dart';
import 'package:windenergy/features/ui/core/widgets/term_validation.dart';

class SignupPage extends StatefulWidget{
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DefaultColors.background,
      body: loading? _buildLoader():_buildForm(),
    );
  }

  Widget _buildLoader(){
    return Center(
      child: SizedBox(
        height: 22,
        width: 22,
        child: CircularProgressIndicator(strokeWidth: 2.5, color: DefaultColors.accent),
      ),
    );
  }

  Widget _buildForm() {
    return LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 40, 24, 32),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight - 72),
              child: Form(
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BackButton(onPressed: (){
                        Navigator.of(context).pushReplacementNamed("/");
                      },),
                      const SizedBox(height: 16),
                      Header2(text: "New account"),
                      const SizedBox(height: 16),
                      HintLabel1(text: "A few pieces of information are all it takes to monitor your wind turbines."),
                      const SizedBox(height: 32),
                      CustomFormLabel(text: "Full name"),
                      const SizedBox(height: 6),
                      StringFormField(hintText: "First and family name"),
                      const SizedBox(height: 20),
                      CustomFormLabel(text: "E-mail"),
                      const SizedBox(height: 6),
                      EmailFormField(),
                      const SizedBox(height: 20),
                      CustomFormLabel(text: "Password"),
                      const SizedBox(height: 6),
                      PasswordFormField(),
                      const SizedBox(height: 20),
                      CustomFormLabel(text: "Confirm password"),
                      const SizedBox(height: 6),
                      PasswordFormField(),
                      const SizedBox(height: 8),
                      TermValidation(onTap: (accepted){}),
                      const SizedBox(height: 20),
                      Expanded(child: SizedBox()),
                      CustomFilledButton(text: "Create my account", onPressed: (){},),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "You already have an account?",
                            style: TextStyle(fontSize: 14, color: DefaultColors.muted),
                          ),
                          const SizedBox(width: 6),
                          CustomTextButton(text: "Sign-In", onPressed: (){
                            Navigator.of(context).pushReplacementNamed("/");
                          },)
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }
    );
  }
}