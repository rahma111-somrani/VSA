import 'package:flutter/material.dart';
import 'package:vsahha/utils/colors.dart';
import 'package:vsahha/widgets/primary_button.dart';

class AppointmentsTab extends StatefulWidget {
  const AppointmentsTab({super.key});

  @override
  State<AppointmentsTab> createState() => _AppointmentsTabState();
}

class _AppointmentsTabState extends State<AppointmentsTab> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();

  DateTime? birthDate;
  DateTime? appointmentDate;
  TimeOfDay? appointmentTime;

  /// DATE PICKER
  Future pickDate(bool isBirth) async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: isBirth ? DateTime(1950) : DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() {
        if (isBirth) {
          birthDate = date;
        } else {
          appointmentDate = date;
        }
      });
    }
  }

  /// TIME PICKER (8 → 18)
  Future pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 9, minute: 0),
    );

    if (time != null) {
      if (time.hour < 8 || time.hour > 18) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Allowed time: 08:00 → 18:00")),
        );
        return;
      }

      setState(() => appointmentTime = time);
    }
  }

  /// TEXT FIELD
  Widget field(String label, TextEditingController c) {
    return TextFormField(
      controller: c,
      validator: (v) => v!.isEmpty ? "Required" : null,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  /// DATE BOX
  Widget dateBox(String title, DateTime? value, VoidCallback tap) {
    return InkWell(
      onTap: tap,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: title,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: Text(
          value == null
              ? "Select date"
              : "${value.day}/${value.month}/${value.year}",
        ),
      ),
    );
  }

  /// TIME BOX
  Widget timeBox() {
    return InkWell(
      onTap: pickTime,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: "Appointment Time",
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: Text(
          appointmentTime == null
              ? "Select time"
              : appointmentTime!.format(context),
        ),
      ),
    );
  }

  /// SUBMIT (local only)
  void submit() {
    if (_formKey.currentState!.validate() &&
        birthDate != null &&
        appointmentDate != null &&
        appointmentTime != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Appointment Saved Locally ✅")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Fill all fields")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 10),

              Text(
                "Appointment Form",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 20),

              field("Name", nameController),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(child: field("Phone", phoneController)),
                  const SizedBox(width: 10),
                  Expanded(child: field("Email", emailController)),
                ],
              ),

              const SizedBox(height: 12),

              dateBox("Date of Birth", birthDate, () => pickDate(true)),
              const SizedBox(height: 12),

              dateBox("Appointment Date", appointmentDate, () => pickDate(false)),
              const SizedBox(height: 12),

              timeBox(),
              const SizedBox(height: 30),

              PrimaryButton(
                text: "SUBMIT",
                onPressed: submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}