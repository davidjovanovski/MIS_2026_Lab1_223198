// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  String _formatDate(DateTime dt) {
    final day = dt.day.toString().padLeft(2, '0');
    final month = dt.month.toString().padLeft(2, '0');
    return '$day.$month.${dt.year}';
  }

  String _formatTime(DateTime dt) {
    final hour = dt.hour.toString().padLeft(2, '0');
    final minute = dt.minute.toString().padLeft(2, '0');
    return '$hour.$minute';
  }

  @override
  Widget build(BuildContext context) {
    final isPast = exam.isPast;

    final cardColor = isPast ? Colors.grey.shade200 : Colors.blue.shade50;
    final borderColor = isPast ? Colors.grey.shade400 : Colors.blue.shade300;
    final accentColor = isPast ? Colors.grey.shade600 : Colors.blue.shade700;
    final textColor = isPast ? Colors.black54 : Colors.black87;

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/details', arguments: exam);
      },
      child: Card(
        color: cardColor,
        elevation: isPast ? 1 : 3,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        shape: RoundedRectangleBorder(
          side: BorderSide(color: borderColor, width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      exam.subject,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: isPast
                          ? Colors.grey.shade500
                          : Colors.green.shade600,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      isPast ? 'Поминат' : 'Иден',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 18, color: accentColor),
                  const SizedBox(width: 6),
                  Text(
                    _formatDate(exam.dt),
                    style: TextStyle(fontSize: 15, color: textColor),
                  ),
                  const SizedBox(width: 20),
                  Icon(Icons.access_time, size: 18, color: accentColor),
                  const SizedBox(width: 6),
                  Text(
                    _formatTime(exam.dt),
                    style: TextStyle(fontSize: 15, color: textColor),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.location_on, size: 18, color: accentColor),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      exam.labs.join(', '),
                      style: TextStyle(fontSize: 15, color: textColor),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
