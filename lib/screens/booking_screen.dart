
import 'package:flutter/material.dart';
import 'package:medibook/contract/keys.dart';
import 'package:medibook/contract/service_scope.dart';
import 'package:medibook/utils/validators.dart';
import 'package:medibook/models/appointment.dart';
import 'package:medibook/screens/appointments_screen.dart';

class BookingScreen extends StatefulWidget {
  final int doctorId;
  final String doctorName;
  final String doctorCity;

  const BookingScreen({
    super.key,
    required this.doctorId,
    required this.doctorName,
    required this.doctorCity,
  });

  @override
  State<BookingScreen> createState()=> _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {

  final _formKey = GlobalKey<FormState>();
  final _patientname = TextEditingController();
  final _phone = TextEditingController();
  final _date = TextEditingController();
  final _time = TextEditingController();
  String? _message;

  Future<void> _confirm() async {
    if (!_formKey.currentState!.validate()) return;
    final scope = ServiceScope.of(context);
    try {
      await scope.store.insert(Appointment(
        doctorId: widget.doctorId,
        doctorName: widget.doctorName,
        patientName: _patientname.text.trim(),
        phone: _phone.text.trim(),
        date: _date.text,
        time: _time.text,
        userEmail: scope.auth.currentEmail ?? '',
      ));
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Booking saved')));
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AppointmentsScreen()),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _message = e.toString());
    }
  }

  @override
  void dispose(){
    _patientname.dispose();
    _phone.dispose();
    _date.dispose();
    _time.dispose();
    super.dispose();
  }

  @override
 Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Book')),
      body: SingleChildScrollView(padding: const EdgeInsets.all(16),child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card( key: K.bookingDoctorCard,color: const Color(0xFFE0F2F1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),child: ListTile(
            title: Text(widget.doctorName ,style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),),
            subtitle: Text(widget.doctorCity,  style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF757575),
            ),),
          ),),
          Form(
              key: _formKey,child: Column(
            children: [
              TextFormField( key:K.patientName,controller: _patientname,decoration: InputDecoration(labelText: 'Patient Name',filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),) , validator: Validators.validatePatientName),
              const SizedBox(height: 12),
              TextFormField( key:K.phone,controller:_phone,decoration: InputDecoration(labelText: 'Phone',filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),) , validator: Validators.validatePhone),
              const SizedBox(height: 12),
              TextFormField( readOnly: true,key:K.date,controller: _date,onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (picked != null) {
                  _date.text =
                  '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
                }
              },decoration: InputDecoration(labelText: 'Date',filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),) , validator: Validators.validateDate),
              const SizedBox(height: 12),
              TextFormField( readOnly: true,key:K.time,controller:_time,onTap: () async {
                final picked =
                await showTimePicker(context: context, initialTime: TimeOfDay.now());
                if (picked != null) {
                  _time.text =
                  '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
                }
              },decoration: InputDecoration(labelText: 'Time',filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),) , validator: Validators.validateTime),
              const SizedBox(height: 12),
              if (_message != null)
                Text(
                  _message!,
                  style: const TextStyle(color: Colors.red),
                ),
              SizedBox(
                height: 48,
                width: double.infinity,
                child: ElevatedButton(
                  key: K.confirm,
                  onPressed: _confirm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00897B),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Confirm Booking'),
                ),
              ),
            ],
          )
          )

        ],
      ),)


    );
  }

}
