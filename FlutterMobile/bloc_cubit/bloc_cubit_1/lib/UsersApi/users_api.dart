// import 'dart:convert';

// import 'package:http/http.dart' as http;

// import '../models/user.dart';

// class UserRepository {
//   //Store Api from jsonplaceholder
//   final String apiUrl = 'https://jsonplaceholder.typicode.com/users';

//   Future<List<User>> fetchUsers() async {

//     //Get values from the api
//     final response = await http.get(Uri.parse(apiUrl));

//     //Check status code if == 200 is fetching success
//     if (response.statusCode == 200) {

//       // return to jsonObject
//       final List<dynamic> data = jsonDecode(response.body);

//       //bring data var to map value to User model
//       return data.map((user) => User.fromJson(user)).toList(); //Return api value to outside this file
//     } else {
//       throw Exception('Failed to fetch users: ${response.statusCode}'); 
//     }
//   }
// }
