import 'package:evently_c17/l10n/app_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../generated/assets.dart';

class EventType {
  final IconData icon;
  final String name;
  final String imagePath;
  EventType({required this.icon, required this.name, required this.imagePath});
  static List<EventType> getEventTypes(BuildContext context) {
    return [
      EventType(
        icon: FontAwesomeIcons.compass,
        imagePath: "",
        name: AppLocalizations.of(context)!.all,
      ),
      EventType(
        icon: FontAwesomeIcons.bicycle,
        imagePath: Assets.imagesSportLight,
        name: AppLocalizations.of(context)!.sport,
      ),
      EventType(
        icon: FontAwesomeIcons.cakeCandles,
        imagePath: Assets.imagesBirthdayLight,
        name: AppLocalizations.of(context)!.birthday,
      ),
      EventType(
        icon: FontAwesomeIcons.handshake,
        imagePath: Assets.imagesMeetingLight,
        name: AppLocalizations.of(context)!.meeting,
      ),
      EventType(
        icon: FontAwesomeIcons.bookOpen,
        imagePath: Assets.imagesBookClubLight,
        name: AppLocalizations.of(context)!.book_club,
      ),
    ];
  }
}
