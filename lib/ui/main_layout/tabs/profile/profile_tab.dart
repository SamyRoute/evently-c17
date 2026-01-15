import 'package:evently_c17/generated/assets.dart';
import 'package:evently_c17/providers/lang_provider.dart';
import 'package:evently_c17/providers/theme_provider.dart';
import 'package:evently_c17/ui/main_layout/tabs/profile/widgtets/setting_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final langProvider = Provider.of<LangProvider>(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 15,
          children: [
            ProfilePictureWidget(),
            Text(
              'John Doe',
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            Text(
              'johnsafwat.route@gmail.com',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            SettingWidget(
              title: "Dark Mode",
              actionIcon: Switch(
                value: themeProvider.currentTheme == ThemeMode.dark,
                onChanged: (value) {
                  themeProvider.toggleTheme(
                    value ? ThemeMode.dark : ThemeMode.light,
                  );
                },
              ),
            ),
            SettingWidget(
              title: "English",
              actionIcon: Switch(
                value: langProvider.currentLang == 'ar',
                onChanged: (value) {
                  langProvider.changeLang(value ? 'ar' : 'en');
                },
              ),
            ),
            SettingWidget(
              title: "Logout",
              actionIcon: Icon(
                Icons.logout,
                size: 40,
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfilePictureWidget extends StatelessWidget {
  const ProfilePictureWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      width: 140,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(Assets.imagesRouteImage),
          fit: BoxFit.contain,
        ),
        shape: BoxShape.circle,
        color: Colors.red,
      ),
    );
  }
}
