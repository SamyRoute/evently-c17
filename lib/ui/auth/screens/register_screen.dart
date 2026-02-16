import 'package:evently_c17/core/app_routes.dart';
import 'package:evently_c17/core/utils/toast_utils.dart';
import 'package:evently_c17/generated/assets.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/utils/dialog_utils.dart';
import '../../../core/utils/firebase_utils.dart';
import '../../../l10n/app_localizations.dart';
import '../../../models/user.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_form_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _nameController;
  late final TextEditingController _confirmPasswordController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _emailController = TextEditingController(text: "test1@gmail.com");
    _passwordController = TextEditingController(text: "12345678Mm&");
    _nameController = TextEditingController(text: "mohamed ahmed");
    _confirmPasswordController = TextEditingController(text: "12345678Mm&");
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _confirmPasswordController.dispose();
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
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 30,
              children: [
                SizedBox(height: 48),
                Text(
                  AppLocalizations.of(context)!.create_account,
                  style: theme.textTheme.labelMedium,
                  textAlign: TextAlign.start,
                ),
                CustomTextFormField(
                  prefixIcon: Icons.person_outline_outlined,
                  labelText: AppLocalizations.of(context)!.enter_name,
                  controller: _nameController,
                  validator: (String? text) {
                    if (text == null || text.isEmpty) {
                      return AppLocalizations.of(context)!.please_enter_name;
                    }
                    return null;
                  },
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
                      return AppLocalizations.of(
                        context,
                      )!.please_enter_password;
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
                CustomTextFormField(
                  suffixIcon: Icons.visibility,
                  prefixIcon: Icons.lock_outline,
                  labelText: AppLocalizations.of(context)!.confirm_password,
                  controller: _confirmPasswordController,
                  validator: (String? text) {
                    if (text == null || text.isEmpty) {
                      return AppLocalizations.of(
                        context,
                      )!.please_enter_rePassword;
                    }
                    if (text != _passwordController.text) {
                      return AppLocalizations.of(
                        context,
                      )!.re_password_validation;
                    } else {
                      return null;
                    }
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
                    AppLocalizations.of(context)!.sign_up,
                    style: theme.textTheme.labelMedium!.copyWith(
                      color: theme.colorScheme.onPrimary,
                    ),
                  ),
                  onPressed: () async {
                    DialogUtils.showLoading(context: context);
                    try {
                      if (_formKey.currentState!.validate()) {
                        print("in register button");
                        final credential = await FirebaseAuth.instance
                            .createUserWithEmailAndPassword(
                              email: _emailController.text,
                              password: _passwordController.text,
                            );

                        await FirebaseUtils.addUserToFirestore(
                          MyUser(
                            name: _nameController.text,
                            email: _emailController.text,
                            id: credential.user?.uid ?? '',
                          ),
                        );
                        print("uid:- ${credential.user?.uid}");
                        Navigator.of(context).pop();
                        ToastUtils.showSuccess("account created successfully");
                        Navigator.of(
                          context,
                        ).pushReplacementNamed(AppRoutes.login);
                      }
                    } on FirebaseAuthException catch (e) {
                      String errorMessage = '';
                      if (e.code == 'weak-password') {
                        print('The password provided is too weak.');
                        errorMessage = 'The password provided is too weak.';
                      } else if (e.code == 'email-already-in-use') {
                        print('The account already exists for that email.');
                        errorMessage =
                            'The account already exists for that email.';
                      }
                      Navigator.of(context).pop();
                      ToastUtils.showError(errorMessage);
                    } catch (e) {
                      print(e);
                    }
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
                          recognizer: TapGestureRecognizer()..onTap = () {},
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
                    AppLocalizations.of(context)!.signup,
                    style: theme.textTheme.labelMedium!.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
