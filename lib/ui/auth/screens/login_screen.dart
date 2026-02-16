import 'package:evently_c17/core/app_routes.dart';
import 'package:evently_c17/core/utils/dialog_utils.dart';
import 'package:evently_c17/core/utils/toast_utils.dart';
import 'package:evently_c17/generated/assets.dart';
import 'package:evently_c17/models/user.dart';
import 'package:evently_c17/providers/user_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../../l10n/app_localizations.dart';
import '../../../providers/events_provider.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_form_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _emailController = TextEditingController(text: "test1@gmail.com");
    _passwordController = TextEditingController(text: "12345678Mm&");
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          isDark
              ? Assets.imagesEventlyTitleDark
              : Assets.imagesEventlyTitleLight,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 17),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 30,
            children: [
              SizedBox(height: 48),
              Text(
                AppLocalizations.of(context)!.login_to_your_account,
                style: theme.textTheme.labelMedium,
                textAlign: TextAlign.start,
              ),
              CustomTextFormField(
                prefixIcon: Icons.email_outlined,
                labelText: AppLocalizations.of(context)!.enter_email,
                controller: _emailController,
                validator: (String? text) {
                  if (text == null || text.isEmpty) {
                    return AppLocalizations.of(context)!.please_enter_email;
                  }
                  final bool emailValid = RegExp(
                    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                  ).hasMatch(text);
                  if (!emailValid) {
                    return AppLocalizations.of(
                      context,
                    )!.please_enter_valid_email;
                  } else {
                    return null;
                  }
                },
              ),
              CustomTextFormField(
                suffixIcon: Icons.visibility,
                prefixIcon: Icons.lock_outline,
                labelText: AppLocalizations.of(context)!.enter_password,
                controller: _passwordController,
                validator: (String? text) {
                  if (text == null || text.isEmpty) {
                    return AppLocalizations.of(context)!.please_enter_password;
                  }
                  final passwordRegex = RegExp(
                    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
                  );
                  if (!passwordRegex.hasMatch(text)) {
                    return AppLocalizations.of(context)!.password_validation;
                  }

                  return null;
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    AppLocalizations.of(context)!.forget_password,

                    style: theme.textTheme.headlineSmall!.copyWith(
                      color: theme.colorScheme.primary,
                      decoration: TextDecoration.underline,
                      decorationStyle: TextDecorationStyle.solid,
                      decorationColor: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
              CustomButton(
                label: Text(
                  AppLocalizations.of(context)!.login,
                  style: theme.textTheme.labelMedium!.copyWith(
                    color: theme.colorScheme.onPrimary,
                  ),
                ),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    DialogUtils.showLoading(context: context);

                    try {
                      final credential = await FirebaseAuth.instance
                          .signInWithEmailAndPassword(
                            email: _emailController.text,
                            password: _passwordController.text,
                          );
                      final userCredential = credential.user;
                      final newUser = MyUser(
                        id: userCredential?.uid ?? '',
                        name: userCredential?.displayName ?? '',
                        email: userCredential?.email ?? '',
                      );
                      print("uid in login:- ${userCredential?.uid}");
                      // context.read<UserProvider>
                      Navigator.of(context).pop();
                      context.read<UserProvider>().updateUser(newUser);
                      context.read<EventsProvider>().getAllEvents(
                        context.read<UserProvider>().currentUser?.id ?? '',
                      );
                      ToastUtils.showSuccess("logged in successfully");
                      Navigator.of(
                        context,
                      ).pushReplacementNamed(AppRoutes.home);
                    } on FirebaseAuthException catch (e) {
                      String errorMessage = '';
                      if (e.code == 'user-not-found') {
                        print('No user found for that email.');
                        errorMessage = 'No user found for that email.';
                      } else if (e.code == 'wrong-password') {
                        print('Wrong password provided for that user.');
                        errorMessage = 'Wrong password provided for that user.';
                      }
                      Navigator.of(context).pop();
                      ToastUtils.showError(errorMessage);
                    }
                  }

                  //TODO: Login Logic
                },
              ),
              Align(
                alignment: Alignment.center,
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: <TextSpan>[
                      TextSpan(
                        text: AppLocalizations.of(
                          context,
                        )!.do_not_have_an_account,
                        style: theme.textTheme.bodyLarge!.copyWith(
                          color: theme.colorScheme.secondary,
                        ),
                      ),
                      TextSpan(
                        text: AppLocalizations.of(context)!.signup,
                        style: theme.textTheme.bodyLarge!.copyWith(
                          color: theme.colorScheme.primary,
                          decoration: TextDecoration.underline,
                          decorationColor: theme.colorScheme.primary,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.of(context).pushNamed(AppRoutes.register);
                          },
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      height: 2,
                      color: theme.colorScheme.outline,
                      endIndent: 16,
                    ),
                  ),
                  Text(
                    AppLocalizations.of(context)!.or,
                    style: TextStyle(color: theme.colorScheme.primary),
                  ),
                  Expanded(
                    child: Divider(
                      height: 2,
                      color: theme.colorScheme.outline,
                      indent: 16,
                    ),
                  ),
                ],
              ),
              CustomButton(
                onPressed: () {},
                backgroundColor: theme.colorScheme.surface,
                icon: Icon(FontAwesomeIcons.google, size: 30),
                label: Text(
                  AppLocalizations.of(context)!.login_with_google,
                  style: theme.textTheme.labelMedium!.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
