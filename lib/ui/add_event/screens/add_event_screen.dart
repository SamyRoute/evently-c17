import 'package:evently_c17/core/app_routes.dart';
import 'package:evently_c17/core/utils/firebase_utils.dart';
import 'package:evently_c17/core/utils/toast_utils.dart';
import 'package:evently_c17/l10n/app_localizations.dart';
import 'package:evently_c17/models/event.dart';
import 'package:evently_c17/providers/user_provider.dart';
import 'package:evently_c17/ui/auth/widgets/custom_button.dart';
import 'package:evently_c17/ui/auth/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../models/event_type.dart';
import '../../../providers/events_provider.dart';
import '../widgets/date_and_time_widget.dart';
import '../widgets/event_type_tab_widget.dart';

class AddEventScreen extends StatefulWidget {
  AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  bool isSelected = false;
  int selectedIndex = 0;
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  DateTime? selectedDate;
  String? formattedDate;
  @override
  void dispose() {
    // TODO: implement dispose
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final eventTypes = EventType.getEventTypes(context).sublist(1);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.add_event,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          spacing: 10,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StatefulBuilder(
              builder: (context, setStateBuilder) {
                return Column(
                  children: [
                    Card(
                      child: Image.asset(eventTypes[selectedIndex].imagePath),
                    ),
                    // EventTypesListView(),
                    SizedBox(
                      height: 50,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) => GestureDetector(
                          onTap: () {
                            selectedIndex = index;
                            setStateBuilder(() {});
                          },
                          child: EventTypeTabWidget(
                            eventType: eventTypes[index],
                            isSelected: selectedIndex == index,
                          ),
                        ),
                        separatorBuilder: (context, index) =>
                            SizedBox(width: 15),
                        itemCount: eventTypes.length,
                      ),
                    ),
                  ],
                );
              },
            ),
            Text(
              AppLocalizations.of(context)!.title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            CustomTextFormField(
              controller: titleController,
              labelText: AppLocalizations.of(context)!.event_title,
            ),
            Text(
              AppLocalizations.of(context)!.description,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            CustomTextFormField(
              controller: descriptionController,
              maxLines: 5,
              labelText: AppLocalizations.of(context)!.event_description,
            ),
            DateAndTimeWidget(
              onTap: chooseDate,
              icon: Icons.calendar_month_outlined,
              label: AppLocalizations.of(context)!.event_date,
              chooseText: formattedDate == null
                  ? AppLocalizations.of(context)!.choose_date
                  : formattedDate ?? '',
            ),
            DateAndTimeWidget(
              onTap: () => chooseTime(),
              icon: Icons.access_time,
              label: AppLocalizations.of(context)!.event_time,
              chooseText: AppLocalizations.of(context)!.choose_time,
            ),
            CustomButton(
              onPressed: () async {
                Event event = Event(
                  eventType: eventTypes[selectedIndex].name,
                  dateTime: selectedDate ?? DateTime.now(),
                  title: titleController.text,
                  description: descriptionController.text,
                  imgPath: eventTypes[selectedIndex].imagePath,
                );
                final userProvider = context.read<UserProvider>();
                FirebaseUtils.addEventToFirestore(
                      event,
                      userProvider.currentUser?.id ?? '',
                    )
                    .then((value) {
                      print("event added successfully");
                      ToastUtils.showSuccess("event added successfully");

                      Navigator.of(context).pushNamed(AppRoutes.home);
                      context.read<EventsProvider>().getAllEvents(
                        context.read<UserProvider>().currentUser?.id ?? '',
                      );
                    })
                    .timeout(Duration(seconds: 5), onTimeout: () {})
                    .catchError((error) {
                      print(error);
                      ToastUtils.showError("error adding event");
                    });
              },
              label: Text(AppLocalizations.of(context)!.add_event),
            ),
          ],
        ),
      ),
    );
  }

  chooseDate() async {
    var chooseDate = await showDatePicker(
      context: context,
      firstDate: DateTime.now().subtract(Duration(days: 365)),
      lastDate: DateTime.now().add(Duration(days: 365)),
      initialDate: DateTime.now(),
    );
    print(chooseDate);
    selectedDate = chooseDate;
    formattedDate = DateFormat('yMd').format(selectedDate!);
    setState(() {});
  }

  chooseTime() async {
    var chooseDate = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    print(chooseDate);
    // selectedDate = chooseDate;
    formattedDate = DateFormat('yMd').format(selectedDate!);
    setState(() {});
  }
}
