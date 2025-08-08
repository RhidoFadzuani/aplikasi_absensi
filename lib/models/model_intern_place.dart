import 'dart:async';
import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

Future<List<InternPlace>> fetchInternPlace() async {
  try {
    List<InternPlace> internPlaces = [];

    final response = await supabase.from('intern_place').select('*');

    print('Response from intern_place: response');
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
          lat: item['lat'],
          long: item['long'],
          radius: item['radius'].toDouble(),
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
  final String lat;
  final String long;
  final double radius;

  const InternPlace({
    // required this.userId,
    required this.id,
    required this.name,
    required this.lat,
    required this.long,
    required this.radius,
  });

  factory InternPlace.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        // 'userId': int userId,
        'id': String id,
        'name': String name,
        'lat': String lat,
        'long': String long,
        'radius': double radius,
        'created_at': String _,
      } =>
        InternPlace(
          // userId: userId,
          id: id,
          name: name,
          lat: lat,
          long: long,
          radius: radius,
        ),
      _ => throw const FormatException('Failed to load fetch InternPlace.'),
    };
  }
}


//atos kie nanaonan???