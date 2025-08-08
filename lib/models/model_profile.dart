import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

Future<Profile> fetchProfile() async {
  final response = await http.get(
    Uri.parse('https://jsonplaceholder.typicode.com/Profiles/1'),
  );

  if (response.statusCode == 200) {
    // If the server did return a 200 OK response,
    // then parse the JSON.
    return Profile.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  } else {
    // If the server did not return a 200 OK response,
    // then throw an exception.
    throw Exception('Failed to load Profile');
  }
}

class Profile {
  final int userId;
  final int id;
  final String kelas;
  final String img;
  final String date_of_birth;


  const Profile({required this.userId, required this.id, required this.kelas, required this.img, required this.date_of_birth});

  factory Profile.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      // ignore: constant_identifier_names
      {'userId': int userId, 'id': int id, 'kelas': String kelas, 'img': String img, 'date_of_birth': String date_of_birth} => Profile(
        userId: userId,
        id: id,
        kelas: kelas,
        date_of_birth: date_of_birth,
        img: img, 
      ),
      _ => throw const FormatException('Failed to load Profile.'),
    };
  }
}

