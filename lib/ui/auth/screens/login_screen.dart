import 'package:evently_c17/generated/assets.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../l10n/app_localizations.dart';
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
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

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
              validator: (String? p1) {
                return null;
              },
            ),
            CustomTextFormField(
              suffixIcon: Icons.visibility,
              prefixIcon: Icons.lock_outline,
              labelText: AppLocalizations.of(context)!.enter_password,
              controller: _emailController,
              validator: (String? p1) {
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
              onPressed: () {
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
                AppLocalizations.of(context)!.login_with_google,
                style: theme.textTheme.labelMedium!.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
