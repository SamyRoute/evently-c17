import 'package:evently_c17/core/app_colors.dart';
import 'package:evently_c17/models/event_type.dart';
import 'package:flutter/material.dart';

class EventTypeTabWidget extends StatelessWidget {
  final bool isSelected;
  final EventType eventType;
  const EventTypeTabWidget({
    super.key,
    required this.eventType,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textTheme = theme.textTheme;
    return Container(
      padding: EdgeInsets.all(9),
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.outline, width: 1),
        color: isSelected
            ? theme.colorScheme.primary
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        spacing: 12,
        children: [
          Icon(
            eventType.icon,
            color: isSelected ? AppColors.white : theme.colorScheme.primary,
          ),
          Text(
            eventType.name,
            style: textTheme.bodyLarge!.copyWith(
              color: isSelected ? AppColors.white : theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
