import 'package:flutter/material.dart';
import 'package:vsahha/dashboard/appointments_tab.dart';
import 'package:vsahha/dashboard/chat_tab.dart';
import 'package:vsahha/dashboard/home_tab.dart';
import 'package:vsahha/dashboard/lab_results_tab.dart';
import 'package:vsahha/dashboard/medical_records_tab.dart';
import 'package:vsahha/dashboard/profile_tab.dart';
import 'package:vsahha/dashboard/settings_tab.dart';
import 'package:vsahha/dashboard/specialists_tab.dart';
import 'package:vsahha/utils/colors.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeTab(),
    ChatTab(),
    AppointmentsTab(),
    ProfileTab(),
    SpecialistsTab(),
    LabResultsTab(),
    MedicalRecordsTab(),
    SettingsTab(),
  ];

  final List<String> _titles = [
    "Home",
    "Chat",
    "Appointments",
    "Profile",
    "Specialists",
    "Lab Results",
    "Medical Records",
    "Settings",
  ];

  final List<IconData> _icons = [
    Icons.home,
    Icons.chat,
    Icons.calendar_month,
    Icons.person,
    Icons.local_hospital,
    Icons.biotech,
    Icons.medical_services,
    Icons.settings,
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.background,

      /// ☰ APPBAR
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: Text(_titles[_currentIndex]),
      ),

      /// 🟦 DRAWER
      drawer: Drawer(
        child: Container(
          color: AppColors.primary,
          child: Column(
            children: [

              const SizedBox(height: 60),
              const Text(
                "VSAHHA",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),

              // 📝 List of menu items
              for (int i = 0; i < _titles.length; i++)
                ListTile(
                  leading: Icon(
                    _icons[i],
                    color: Colors.white,
                  ),
                  title: Text(
                    _titles[i],
                    style: const TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    setState(() {
                      _currentIndex = i;
                    });
                    Navigator.pop(context); // Close drawer
                  },
                ),

              const Spacer(),

              const ListTile(
                leading: Icon(Icons.logout, color: Colors.white),
                title: Text(
                  "Logout",
                  style: TextStyle(color: Colors.white),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      /// 📄 BODY (Keep state)
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
    );
  }
}