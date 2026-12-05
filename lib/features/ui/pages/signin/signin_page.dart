import 'package:material_ui/material_ui.dart';
import 'package:windenergy/features/ui/core/themes/default.dart';
import 'package:windenergy/features/ui/core/widgets/custom_buttons.dart';
import 'package:windenergy/features/ui/core/widgets/custom_form_label.dart';
import 'package:windenergy/features/ui/core/widgets/custom_text_button.dart';
import 'package:windenergy/features/ui/core/widgets/custom_text_form_field.dart';
import 'package:windenergy/features/ui/core/widgets/headers.dart';
import 'package:windenergy/features/ui/core/widgets/hint_labels.dart';
import 'package:windenergy/features/ui/core/widgets/logo.dart';

class SigninPage extends StatefulWidget{
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  final loading = false;
  final _formKey = GlobalKey<FormState>();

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
                key: _formKey,
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Logo(),
                      const SizedBox(height: 16),
                      Header1(text: "Welcome to windenergy"),
                      const SizedBox(height: 16),
                      HintLabel1(text: "Sign-in to monitor your wind turbines in realtime"),
                      const SizedBox(height: 32),
                      CustomFormLabel(text: "E-mail"),
                      const SizedBox(height: 6),
                      EmailFormField(),
                      const SizedBox(height: 20),
                      CustomFormLabel(text: "Password"),
                      const SizedBox(height: 6),
                      PasswordFormField(),
                      const SizedBox(height: 8),
                      CustomTextButton(text: "Recover password",onPressed: (){},),
                      Expanded(child: SizedBox()),
                      CustomFilledButton(text: "Sign-In", onPressed: (){
                        final valid = _formKey.currentState!.validate();
                        if(valid){
                          
                        }
                      },),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Don't have an account ?",
                            style: TextStyle(fontSize: 14, color: DefaultColors.muted),
                          ),
                          const SizedBox(width: 6),
                          CustomTextButton(text: "Sign-Up", onPressed: (){
                            Navigator.of(context).pushReplacementNamed("/signup");
                          }),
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