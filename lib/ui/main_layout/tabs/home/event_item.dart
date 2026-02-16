import 'package:evently_c17/core/utils/string_extension.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../models/event.dart';
import '../../../../providers/events_provider.dart';
import '../../../../providers/user_provider.dart';

class EventItem extends StatelessWidget {
  final Event event;
  const EventItem({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    String imgpath = event.imgPath.getThemedImagePath(context);

    return Container(
      padding: EdgeInsets.all(15),
      height: MediaQuery.sizeOf(context).height * .3,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(image: AssetImage(imgpath), fit: BoxFit.fill),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          DateContainer(event: event),
          TitleContainer(event: event),
        ],
      ),
    );
  }
}

class DateContainer extends StatelessWidget {
  final Event event;
  const DateContainer({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline,
          width: 2,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            event.dateTime.day.toString(),
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          SizedBox(width: 4),
          Text(
            DateFormat('MMM').format(event.dateTime),
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class TitleContainer extends StatelessWidget {
  final Event event;
  const TitleContainer({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline,
          width: 2,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(event.title, style: Theme.of(context).textTheme.titleSmall),
          Spacer(),
          InkWell(
            onTap: () {
              event.isFavourite = !event.isFavourite;
              context.read<EventsProvider>().updateEventFavourite(
                event,
                context.read<UserProvider>().currentUser?.id ?? '',
              );
            },
            child: Icon(
              event.isFavourite ? Icons.favorite : Icons.favorite_border,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}
