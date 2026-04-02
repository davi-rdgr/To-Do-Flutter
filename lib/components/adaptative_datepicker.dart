import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'dart:io';
import 'package:intl/intl.dart';

class AdaptativeDatePicker extends StatelessWidget {
  final DateTime? selectedDate;
  final Function(DateTime) onDateChanged;

  const AdaptativeDatePicker({
    required this.selectedDate,
    required this.onDateChanged,
    super.key,
  });

  void _showDatePicker(BuildContext context) async {
    final now = DateTime.now();
    final oneYearLater = DateTime(now.year + 1, now.month, now.day);

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: oneYearLater,
    );
    if (pickedDate == null) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime == null) return;

    final fullDateTime = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    ).toLocal();

    onDateChanged(fullDateTime);
  }

  @override
  Widget build(BuildContext context) {
    // depois dar jeito de reusar isso
    final now = DateTime.now();
    final oneYearLater = DateTime(now.year + 1, now.month, now.day);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Platform.isIOS
            ? Container(
                height: 180,
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: now,
                  minimumDate: now,
                  maximumDate: oneYearLater,
                  onDateTimeChanged: onDateChanged,
                ),
              )
            : Container(
                height: 70,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          selectedDate == null
                              ? 'Nenhuma data final selecionada!'
                              : 'Data final: ${DateFormat('dd/MM/yyyy HH:mm').format(selectedDate!)}',
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        TextButton(
                          style:
                              TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                minimumSize: Size(0, 0),
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ).copyWith(
                                minimumSize: WidgetStateProperty.all(
                                  Size(0, 20),
                                ),
                              ),
                          onPressed: () => _showDatePicker(context),
                          child: const Text('Selecionar data'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
      ],
    );
  }
}
