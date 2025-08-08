import 'dart:async';
import 'dart:ffi';
import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

Future<List<Record>> fetchRecord() async {
  try {
    List<Record> record = [];

    final response = await supabase.from('record').select('*');

    print('Response from record: response');
    print(response);

    if (response.isEmpty) {
      throw Exception('No intern places found');
    }

    for (var item in response) {
      record.add(
        Record(
          // userId: item['userId'],
          id: item['id'],
          clock_in: item['clock_in'],
          clock_out: item['clock_out'],
          approval: item['approval'],
          approval_by: item['approval_by'],
        ),
      );
    }

    print('Intern places fetched successfully: ${record.length} items');
    print(record.first.id);

    return record;
  } catch (e) {
    throw Exception('Failed to load intern place: $e');
  }
}

class Record {
  // final int userId;
  final String id;
  final Int clock_in;
  final Int clock_out;
  final String approval;
  final String approval_by;

  const Record({
    // required this.userId,
    required this.id,
    required this.clock_in,
    required this.clock_out,
    required this.approval,
    required this.approval_by,
  });

  factory Record.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        // 'userId': int userId,
        'id': String id,
        'clock_in': Int clock_in,
        'clock_out': Int clock_out,
        'approval': String approval,
        'approval_by': String approval_by,
        'created_at': String _,
      } =>
        Record(
          // userId: userId,
          id: id,
          clock_in: clock_in,
         clock_out:clock_out,
          approval: approval,
          approval_by: approval_by,
        ),
      _ => throw const FormatException('Failed to load fetch Record.'),
    };
  }
}
