import 'dart:async';
import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

Future<List<InternPlace>> fetchInternPlace() async {
  try {
    List<InternPlace> internPlaces = [];

    final response = await supabase.from('role').select('*');

    print('Response from role: response');
    print(response);

    if (response.isEmpty) {
      throw Exception('No intern places found');
    }

    for (var item in response) {
      internPlaces.add(
        InternPlace(
          // userId: item['userId'],
          id: item['id'],
          name: item['name'],
        ),
      );
    }

    print('Intern places fetched successfully: ${internPlaces.length} items');
    print(internPlaces.first.name);

    return internPlaces;
  } catch (e) {
    throw Exception('Failed to load intern place: $e');
  }
}

class InternPlace {
  // final int userId;
  final String id;
  final String name;


  const InternPlace({
    // required this.userId,
    required this.id,
    required this.name,
 
  });

  factory InternPlace.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        // 'userId': int userId,
        'id': String id,
        'name': String name,
       
      } =>
        InternPlace(
          // userId: userId,
          id: id,
          name: name,
                  ),
      _ => throw const FormatException('Failed to load fetch InternPlace.'),
    };
  }
}
