
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medibook/contract/keys.dart';
import 'package:medibook/contract/service_scope.dart';
import 'package:medibook/models/appointment.dart';


class AppointmentsScreen  extends StatefulWidget {
  const AppointmentsScreen ({super.key});

  @override
    State<AppointmentsScreen> createState() => _AppointmentScreenState();
}
class _AppointmentScreenState extends State<AppointmentsScreen> {
  List<Appointment> _appointments = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadBookings();
  }
  Future<void> _confirmDelete(Appointment a) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete booking?'),
        content: Text('Delete the booking for ${a.patientName}?'),
        actions: [
          TextButton(key: K.cancelDelete,
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(key: K.confirmDelete,
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok == true) {
      if (!mounted) return;
      await ServiceScope.of(context).store.delete(a.id!);
      if (!mounted) return;
      await _loadBookings();
    }
  }
  Future<void> _loadBookings() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final scope = ServiceScope.of(context);
      final email = scope.auth.currentEmail;
      final all = await scope.store.getAll();
      if (!mounted) return;
      setState(() {
        _appointments =
            all.where((a) => email != null && a.userEmail == email).toList();
      });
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
      body = const Center(child: CircularProgressIndicator());
    } else if (_error != null) {
      body = Center(
        child: Text(_error!, style: const TextStyle(color: Colors.red)),
      );
    } else if (_appointments.isEmpty) {
      body = const Center(
        child: Text(
          'No bookings yet.',
          key: K.emptyAppointments,
          style: TextStyle(
            fontSize: 16,
            color: Color(0xFF757575),
          ),
        ),
      );
    } else {
      body = ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _appointments.length,
        itemBuilder: (context, index) {
          final a = _appointments[index];
          return  Card(
              key: K.appointmentCard(a.id!),
              color: Colors.white,
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8)),
            child: ListTile(
              title: Text(
                a.patientName,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                '${a.doctorName}\n${a.date}',
                style: const TextStyle(fontSize: 14, color: Color(0xFF757575)),
              ),
              isThreeLine: true,
              trailing: IconButton(
                key: K.appointmentDelete(a.id!),
                icon: const Icon(
                  Icons.delete_outline,
                  color: Colors.red,
                ),
                onPressed: () => _confirmDelete(a),
              ),
            ),
          );
        },
      );
    }
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'My appointments',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF00897B),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: body,
    );
  }
}
