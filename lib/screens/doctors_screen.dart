
import 'package:flutter/material.dart';
import 'package:medibook/contract/keys.dart';
import 'package:medibook/contract/service_scope.dart';
import 'package:medibook/models/doctor.dart';
import 'package:medibook/screens/appointments_screen.dart';
import 'package:medibook/screens/booking_screen.dart';
import 'package:medibook/screens/login_screen.dart';




class DoctorsScreen extends StatefulWidget {

  const DoctorsScreen({super.key});

  @override
    State<DoctorsScreen> createState() => _DoctorsScreenState();

}

class _DoctorsScreenState extends State<DoctorsScreen> {
  List<Doctor> _doctors = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadDoctors();
  }

  Future<void> _loadDoctors() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await ServiceScope.of(context).api.fetchDoctors();
      if (!mounted) return;
      setState(() => _doctors = results);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    if (_loading) {
      body = const Center(child:CircularProgressIndicator(key: K.doctorsLoading,));
    } else if (_error != null) {
      body = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_error!,key: K.doctorsError, style: const TextStyle(color: Colors.red)),
            TextButton(onPressed: _loadDoctors, child: const Text('Retry')),
          ],
        ),
      );
    } else {
      body = ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _doctors.length,
        itemBuilder: (context, index) {
          final d = _doctors[index];
          return Card(key: K.doctorCard(d.id),
            color: Colors.white,
            child: ListTile(
                title: Text(
                  d.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              subtitle: Text('${d.city}, ${d.phone}'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BookingScreen(
                    doctorId: d.id,
                    doctorName: d.name,
                    doctorCity: d.city,
                  ),
                ),
              ),
            ),
          );
        },
      );
    }
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('Doctors'),
        actions: [
            IconButton(key: K.openAppointments,
              icon: const Icon(Icons.calendar_month),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>  const AppointmentsScreen(),
                  ),
                );
              },
            ),
          IconButton(key: K.logout,
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ServiceScope.of(context).auth.signOut();

              if (!context.mounted) return;

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginScreen(),
                ),
                    (route) => false,
              );
            },
          ),
          ],

      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, ${ServiceScope.of(context).auth.currentEmail}',
              key: K.greeting,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: body,
            ),
          ],
        ),
      ),
    );
  }
}
