import 'package:flutter/material.dart';
import 'package:slide_to_act/slide_to_act.dart';

class CardRecord extends StatelessWidget {
  final String datangTime;
  final String pulangTime;
  final VoidCallback? onRekam;

  const CardRecord({
    super.key,
    this.datangTime = '07:00',
    this.pulangTime = '17:00',
    this.onRekam,
  });

  Widget _buildTimeItem(String label, String time) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: const Color(0xFFBBDEFB),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.check_circle,
              color: Colors.white,
              size: 30,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 14, color: Color.fromARGB(255, 0, 0, 0)),
              ),
              const SizedBox(height: 1),
              Text(
                time,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(255, 255, 255, 255),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Rekam Kehadiran',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildTimeItem('Datang', datangTime),
                const SizedBox(width: 12),
                _buildTimeItem('Pulang', pulangTime),
              ],
            ),
            const SizedBox(height: 16),
            SlideAction(
              sliderButtonIconPadding: 14,
              height: 60,
              text: "Geser untuk Rekam Kehadiran",
              textStyle: const TextStyle(
                fontSize: 12,
                color: Color.fromARGB(255, 0, 0, 0),
                fontWeight: FontWeight.bold,
              ),
              outerColor: const Color.fromARGB(255, 194, 192, 192),
              innerColor: const Color.fromARGB(255, 0, 0, 0),
              onSubmit: onRekam != null ? () async => onRekam!() : null,
              elevation: 0,
              borderRadius: 8,
            ),
          ],
        ),
      ),
    );
  }
}
