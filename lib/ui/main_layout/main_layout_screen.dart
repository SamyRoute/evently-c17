import 'package:evently_c17/core/app_colors.dart';
import 'package:evently_c17/core/app_routes.dart';
import 'package:evently_c17/generated/assets.dart';
import 'package:evently_c17/l10n/app_localizations.dart';
import 'package:evently_c17/ui/main_layout/tabs/favourite/favourite_tab.dart';
import 'package:evently_c17/ui/main_layout/tabs/home/home_tab.dart';
import 'package:evently_c17/ui/main_layout/tabs/profile/profile_tab.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/events_provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/user_provider.dart';

class MainLayoutScreen extends StatefulWidget {
  MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int currentIndex = 0;
  List<Widget> tabs = [HomeTab(), FavouriteTab(), ProfileTab()];
  @override
  void initState() {
    // TODO: implement initState
    context.read<EventsProvider>().getAllEvents(
      context.read<UserProvider>().currentUser?.id ?? '',
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.read<ThemeProvider>();

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(AppRoutes.addEvent);
        },
        child: Icon(Icons.add, size: 30, color: AppColors.white),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          if (index == 1) {
            context.read<EventsProvider>().filterFavouriteEvents(
              context.read<UserProvider>().currentUser?.id ?? '',
            );
          }
          setState(() {
            currentIndex = index;
          });
        },
        destinations: [
          NavigationDestination(
            icon: ImageIcon(AssetImage(Assets.imagesHome)),
            selectedIcon: ImageIcon(AssetImage(Assets.imagesHomeSelected)),
            label: AppLocalizations.of(context)!.home,
          ),
          NavigationDestination(
            icon: ImageIcon(AssetImage(Assets.imagesFavourite)),
            selectedIcon: ImageIcon(AssetImage(Assets.imagesFavouriteSelected)),
            label: AppLocalizations.of(context)!.favorite,
          ),
          NavigationDestination(
            icon: ImageIcon(AssetImage(Assets.imagesProfile)),
            selectedIcon: ImageIcon(AssetImage(Assets.imagesProfileSelected)),
            label: AppLocalizations.of(context)!.profile,
          ),
        ],
      ),
      body: tabs[currentIndex],
    );
  }
}
