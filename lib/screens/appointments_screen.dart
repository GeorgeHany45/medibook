
import 'package:flutter/cupertino.dart';
import 'package:medibook/contract/service_scope.dart';
import 'package:path/path.dart';

class AppointmentsScreen  extends StatefulWidget {
  const AppointmentsScreen ({super.key});

  @override
    State<AppointmentsScreen> createState() => _AppointmentScreenState;
}
class _AppointmentScreenState extends AppointmentsScreen {

  @override
  Future<void> loadBookings()async {
    try{
      final results = await ServiceScope.of(context).store.getAll();
    }
    catch(e){

    }
  }
}
