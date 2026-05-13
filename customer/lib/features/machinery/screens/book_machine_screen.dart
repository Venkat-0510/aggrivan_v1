import 'package:flutter/material.dart';
import 'package:customer/generated/app_localizations.dart';
import '../../../models/machine_model.dart';
import 'otp_screen.dart';

class BookMachineScreen extends StatefulWidget {
  final Machine machine;

  const BookMachineScreen({super.key, required this.machine});

  @override
  State<BookMachineScreen> createState() => _BookMachineScreenState();
}

class _BookMachineScreenState extends State<BookMachineScreen> {
  DateTime? selectedDate;
  final TextEditingController _locationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text('${l10n.bookNow} ${widget.machine.name}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.selectDate,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            InkWell(
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 30)),
                );
                if (date != null) {
                  setState(() {
                    selectedDate = date;
                  });
                }
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      selectedDate == null 
                        ? 'Choose a date' 
                        : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                      style: TextStyle(
                        fontSize: 16,
                        color: selectedDate == null ? Colors.grey : Colors.black,
                      ),
                    ),
                    const Icon(Icons.calendar_month, color: Colors.grey),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              l10n.enterLocation,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _locationController,
              decoration: const InputDecoration(
                hintText: 'Work site location',
                prefixIcon: Icon(Icons.location_on),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: selectedDate != null && _locationController.text.isNotEmpty
                ? () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const OtpScreen()),
                    );
                  }
                : null,
              child: Text(l10n.submitBooking),
            ),
          ],
        ),
      ),
    );
  }
}
