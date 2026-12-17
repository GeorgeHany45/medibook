import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/doctor.dart';
import '../contract/services.dart';
class HttpDoctorApi implements DoctorApi{

  final http.Client client;

  HttpDoctorApi({http.Client? client}) : client = client ?? http.Client();

@override
Future <List<Doctor>> fetchDoctors()async {

  final response = await client.get(
    Uri.parse('https://jsonplaceholder.typicode.com/users'),
  );
  if (response.statusCode != 200) {
    throw Exception('Failed to load doctors: ${response.statusCode}');
  }
  final data = jsonDecode(response.body) as List<dynamic>;
  return data
      .map((item) => Doctor.fromJson(item as Map<String, dynamic>))
      .toList();
}

}
